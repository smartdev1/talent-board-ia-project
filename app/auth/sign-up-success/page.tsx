import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from '@/components/ui/card'
import { BrainCircuit } from 'lucide-react'

export default function SignUpSuccessPage() {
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
              Inscription reussie !
            </CardTitle>
            <CardDescription>
              Verifiez votre email pour confirmer
            </CardDescription>
          </CardHeader>
          <CardContent>
            <p className="text-sm text-muted-foreground">
              Votre compte a ete cree avec succes. Veuillez verifier votre
              boite de reception pour confirmer votre adresse email avant de
              vous connecter.
            </p>
          </CardContent>
        </Card>
      </div>
    </div>
  )
}
