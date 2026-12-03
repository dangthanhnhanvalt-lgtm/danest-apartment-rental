-- DaNest 10B: create a viewing request and its proposed appointment atomically.
-- Run in Supabase SQL Editor after the existing inquiry and 09C2 viewing migrations.
-- This function delegates account, listing and request validation to danest_create_inquiry.
CREATE OR REPLACE FUNCTION public.danest_create_inquiry_with_viewing_10b(
  p_listing_id uuid, p_type text, p_message text, p_budget numeric,
  p_duration_months integer, p_move_in_date date, p_occupant_count integer,
  p_preferences text[], p_viewing_at timestamptz
) RETURNS uuid
LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
DECLARE v_id uuid; v_owner uuid;
BEGIN
  IF p_type <> 'viewing-request' OR p_viewing_at IS NULL OR p_viewing_at <= now() THEN
    RAISE EXCEPTION 'A future viewing time is required';
  END IF;
  PERFORM pg_advisory_xact_lock(6040605);
  v_id := public.danest_create_inquiry(
    p_listing_id, p_type, p_message, p_budget, p_duration_months,
    p_move_in_date, p_occupant_count, p_preferences
  );
  PERFORM public.danest_check_viewing_conflict_09c2(v_id,p_viewing_at);
  UPDATE public.inquiries SET proposed_at=p_viewing_at,proposed_by=auth.uid(),updated_at=now()
  WHERE id=v_id AND tenant_id=auth.uid() AND status='new';
  IF NOT FOUND THEN RAISE EXCEPTION 'Could not save the proposed viewing'; END IF;
  SELECT owner_id INTO v_owner FROM public.properties WHERE id=p_listing_id;
  IF v_owner IS NOT NULL THEN
    INSERT INTO public.notifications(recipient_id,inquiry_id,type,payload)
    VALUES(v_owner,v_id,'inquiry-viewing-scheduled',
      jsonb_build_object('event','proposal','proposed_at',p_viewing_at));
  END IF;
  RETURN v_id;
END $$;
REVOKE ALL ON FUNCTION public.danest_create_inquiry_with_viewing_10b(uuid,text,text,numeric,integer,date,integer,text[],timestamptz) FROM PUBLIC,anon;
GRANT EXECUTE ON FUNCTION public.danest_create_inquiry_with_viewing_10b(uuid,text,text,numeric,integer,date,integer,text[],timestamptz) TO authenticated;

-- Confirmation for an initial (new-status) viewing request.
CREATE OR REPLACE FUNCTION public.danest_confirm_initial_viewing_10b(p_inquiry_id uuid,p_expected_at timestamptz)
RETURNS timestamptz LANGUAGE plpgsql SECURITY DEFINER SET search_path='' AS $$
DECLARE v_i public.inquiries%ROWTYPE; v_owner uuid;
BEGIN
  PERFORM pg_advisory_xact_lock(6040605);
  SELECT * INTO STRICT v_i FROM public.inquiries WHERE id=p_inquiry_id FOR UPDATE;
  SELECT owner_id INTO v_owner FROM public.properties WHERE id=v_i.listing_id;
  IF auth.uid() IS DISTINCT FROM v_owner OR v_i.status <> 'new' OR
     v_i.type <> 'viewing-request' OR v_i.proposed_by IS DISTINCT FROM v_i.tenant_id OR
     v_i.proposed_at IS NULL OR v_i.proposed_at <= now() OR
     v_i.proposed_at IS DISTINCT FROM p_expected_at OR
     NOT EXISTS(SELECT 1 FROM public.profiles WHERE id=v_i.tenant_id AND account_status='active') OR
     NOT EXISTS(SELECT 1 FROM public.profiles WHERE id=v_owner AND account_status='active') THEN
    RAISE EXCEPTION 'No valid initial viewing proposal';
  END IF;
  PERFORM public.danest_check_viewing_conflict_09c2(p_inquiry_id,p_expected_at);
  UPDATE public.inquiries SET status='viewing_scheduled',scheduled_at=p_expected_at,
    proposed_at=NULL,proposed_by=NULL,updated_at=now() WHERE id=p_inquiry_id;
  INSERT INTO public.inquiry_status_history(inquiry_id,from_status,to_status,actor_id)
  VALUES(p_inquiry_id,'new','viewing_scheduled',auth.uid());
  INSERT INTO public.notifications(recipient_id,inquiry_id,type,payload)
  VALUES(v_i.tenant_id,p_inquiry_id,'inquiry-viewing-scheduled',
    jsonb_build_object('event','confirmed','scheduled_at',p_expected_at));
  RETURN p_expected_at;
END $$;
REVOKE ALL ON FUNCTION public.danest_confirm_initial_viewing_10b(uuid,timestamptz) FROM PUBLIC,anon;
GRANT EXECUTE ON FUNCTION public.danest_confirm_initial_viewing_10b(uuid,timestamptz) TO authenticated;
