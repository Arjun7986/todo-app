-- Todo App Schema for Supabase
-- Run this in your Supabase SQL Editor (https://supabase.com/dashboard/project/iuqsfnuuexydolqmuerj/sql)

-- Create the todos table with project prefix
CREATE TABLE todo_app_todos (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  text TEXT NOT NULL,
  completed BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable Row Level Security
ALTER TABLE todo_app_todos ENABLE ROW LEVEL SECURITY;

-- Policy: Users can only see their own todos
CREATE POLICY "Users can view their own todos"
  ON todo_app_todos
  FOR SELECT
  USING (auth.uid() = user_id);

-- Policy: Users can insert their own todos
CREATE POLICY "Users can insert their own todos"
  ON todo_app_todos
  FOR INSERT
  WITH CHECK (auth.uid() = user_id);

-- Policy: Users can update their own todos
CREATE POLICY "Users can update their own todos"
  ON todo_app_todos
  FOR UPDATE
  USING (auth.uid() = user_id);

-- Policy: Users can delete their own todos
CREATE POLICY "Users can delete their own todos"
  ON todo_app_todos
  FOR DELETE
  USING (auth.uid() = user_id);

-- Create index for faster queries by user
CREATE INDEX todo_app_todos_user_id_idx ON todo_app_todos(user_id);
