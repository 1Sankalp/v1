-- Public profile reads for Superfolio (anon visitors can load /[username])

ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.social_links ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Public can read users" ON public.users;
CREATE POLICY "Public can read users"
ON public.users FOR SELECT
TO anon, authenticated
USING (true);

DROP POLICY IF EXISTS "Users update own row" ON public.users;
CREATE POLICY "Users update own row"
ON public.users FOR UPDATE
TO authenticated
USING (auth.uid() = id);

DROP POLICY IF EXISTS "Public can read projects" ON public.projects;
CREATE POLICY "Public can read projects"
ON public.projects FOR SELECT
TO anon, authenticated
USING (true);

DROP POLICY IF EXISTS "Owners manage projects" ON public.projects;
CREATE POLICY "Owners manage projects"
ON public.projects FOR ALL
TO authenticated
USING (auth.uid() = user_id)
WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Public can read social links" ON public.social_links;
CREATE POLICY "Public can read social links"
ON public.social_links FOR SELECT
TO anon, authenticated
USING (true);

DROP POLICY IF EXISTS "Owners manage social links" ON public.social_links;
CREATE POLICY "Owners manage social links"
ON public.social_links FOR ALL
TO authenticated
USING (auth.uid() = user_id)
WITH CHECK (auth.uid() = user_id);