import Foundation
import Supabase

let supabase = SupabaseClient(
    supabaseURL: URL(string: "https://yahoxyfnmvobthszxuyy.supabase.co")!,
    supabaseKey: "sb_publishable_LpK3XbTPkknKC6N72AhIMA_peI-yomr",
    options: SupabaseClientOptions(
        auth: .init(
            emitLocalSessionAsInitialSession: true
        )
    )
)
