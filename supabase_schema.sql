-- Supabase Dashboard > SQL Editor bölümünde çalıştırın.
CREATE TABLE IF NOT EXISTS public.app_state (
  id text PRIMARY KEY,
  data jsonb NOT NULL,
  updated_at timestamptz DEFAULT now()
);

-- RLS (Row Level Security) aç ve istemci okuma/yazma politikalarını tanımla
-- Not: Üretim ortamında admin yazma işlemleri için Supabase Auth kullanmanız önerilir.
ALTER TABLE public.app_state ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Allow public read" ON public.app_state;
CREATE POLICY "Allow public read"
  ON public.app_state
  FOR SELECT
  USING (true);

DROP POLICY IF EXISTS "Allow public insert" ON public.app_state;
CREATE POLICY "Allow public insert"
  ON public.app_state
  FOR INSERT
  WITH CHECK (true);

DROP POLICY IF EXISTS "Allow public update" ON public.app_state;
CREATE POLICY "Allow public update"
  ON public.app_state
  FOR UPDATE
  USING (true)
  WITH CHECK (true);