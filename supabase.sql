
create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  nome text not null,
  role text not null default 'colaborador'
    check (role in (
      'admin_master',
      'gerente_operacional',
      'supervisor',
      'colaborador'
    )),
  created_at timestamptz default now()
);

create table public.clientes (
  id uuid primary key default gen_random_uuid(),
  nome text not null,
  created_at timestamptz default now()
);

create table public.lojas (
  id uuid primary key default gen_random_uuid(),
  cliente_id uuid references public.clientes(id),
  nome text not null,
  endereco text,
  created_at timestamptz default now()
);

create table public.funcionarios (
  id uuid primary key default gen_random_uuid(),
  usuario_id uuid references auth.users(id),
  nome text not null,
  cargo text,
  created_at timestamptz default now()
);

create table public.operacoes (
  id uuid primary key default gen_random_uuid(),
  loja_id uuid references public.lojas(id),
  atividade text not null,
  data_operacao date,
  created_at timestamptz default now()
);

create table public.presencas (
  id uuid primary key default gen_random_uuid(),
  funcionario_id uuid references public.funcionarios(id),
  operacao_id uuid references public.operacoes(id),
  status text not null default 'presente'
    check (status in ('presente', 'falta', 'atrasado')),
  created_at timestamptz default now()
);

alter table public.profiles enable row level security;
alter table public.clientes enable row level security;
alter table public.lojas enable row level security;
alter table public.funcionarios enable row level security;
alter table public.operacoes enable row level security;
alter table public.presencas enable row level security;
