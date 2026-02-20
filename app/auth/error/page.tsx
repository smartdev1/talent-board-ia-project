import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card'
import { BrainCircuit } from 'lucide-react'
import Link from 'next/link'

export default async function AuthErrorPage({
  searchParams,
}: {
  searchParams: Promise<{ error: string }>
}) {
  const params = await searchParams

  return (
    <div className="w-full max-w-sm">
      <div className="flex flex-col gap-6">
        <div className="flex items-center justify-center gap-2">
          <div className="flex h-10 w-10 items-center justify-center rounded-lg bg-primary">
            <BrainCircuit className="h-5 w-5 text-primary-foreground" />
          </div>
          <span className="text-xl font-semibold text-foreground">
            Talent Board AI
          </span>
        </div>
        <Card>
          <CardHeader>
            <CardTitle className="text-2xl text-card-foreground">
              Une erreur est survenue
            </CardTitle>
          </CardHeader>
          <CardContent className="flex flex-col gap-4">
            {params?.error ? (
              <p className="text-sm text-muted-foreground">
                {'Code erreur : '}{params.error}
              </p>
            ) : (
              <p className="text-sm text-muted-foreground">
                Une erreur non specifiee est survenue.
              </p>
            )}
            <Link
              href="/auth/login"
              className="text-sm text-primary underline underline-offset-4 hover:text-primary/80"
            >
              Retour a la connexion
            </Link>
          </CardContent>
        </Card>
      </div>
    </div>
  )
}
