export type WatchStatus =
  | 'in_collection' | 'for_sale' | 'for_exchange'
  | 'consignment' | 'in_repair' | 'for_expertise' | 'sold_by_pro' | 'purchased_by_pro' | 'returned';

export type Plan = 'free' | 'premium';
export type AccountType = 'free' | 'pro_basic' | 'pro_premium' | 'admin';

export interface Profile {
  id: string;
  username: string | null;
  full_name: string | null;
  profile_picture_url: string | null;
  wrist_size_cm: number | null;
  is_public: boolean | null;
  /** Présentation affichée sur le profil public (migration sociale du 10/11). */
  bio?: string | null;
  allow_private_messages?: boolean | null;
  preferred_language?: string | null;
  time_zone?: string | null;
  theme_preference?: string | null;
  /** Apparence choisie (migration du 03/12) : NULL tant que le membre n'a rien choisi. */
  ui_theme?: string | null;
  ui_titles?: string | null;
  ui_prefs_at?: string | null;
  account_type: AccountType | null;
  plan: Plan | null;
  created_at?: string | null;
  /** Fin de l'accueil des nouveaux membres ; absent si la migration du 23/10 n'est pas passée. */
  onboarded_at?: string | null;
}

export interface Photo {
  id: string;
  storage_path: string;
  photo_type: 'watch_only' | 'wrist_shot';
  is_main_photo: boolean;
  is_public_gallery?: boolean | null;
  created_at?: string | null;
  /** Jour porté, pour une photo prise lors d'un Wrist Check (AAAA-MM-JJ). */
  worn_on?: string | null;
}

export interface Watch {
  id: string;
  user_id: string;
  brand: string;
  model: string;
  reference_number: string | null;
  movement: string | null;
  /** Calibre du mouvement (ex. NH35) */
  caliber: string | null;
  /** Numéro de série : privé, jamais publié (assurance, déclaration de vol) */
  serial_number?: string | null;
  year_of_production: number | null;
  case_diameter_mm: number | null;
  lug_to_lug_mm: number | null;
  lug_width_mm: number | null;
  dial_color: string | null;
  case_material: string | null;
  bracelet_material: string | null;
  bracelet_type: string | null;
  condition: string | null;
  box_papers_status: string | null;
  purchase_price: number | null;
  purchase_date: string | null;
  purchase_location: string | null;
  current_estimated_value: number | null;
  last_service_date: string | null;
  notes_history: string | null;
  current_status: WatchStatus;
  sale_price: number | null;
  sale_city?: string | null;
  sale_note?: string | null;
  listed_at?: string | null;
  passport_public: boolean | null;
  created_at: string;
  updated_at?: string | null;
  photos?: Photo[];
}

export type WatchInput = Omit<Watch, 'id' | 'user_id' | 'created_at' | 'updated_at' | 'photos' | 'listed_at'>;

export interface WearLog {
  id: string;
  watch_id: string;
  worn_on: string; // AAAA-MM-JJ
  note: string | null;
}

export type MaintenanceKind =
  | 'revision' | 'polissage' | 'reglage' | 'etancheite' | 'reparation' | 'pile' | 'bracelet' | 'autre';

export interface MaintenanceEntry {
  id: string;
  watch_id: string;
  performed_on: string;
  kind: MaintenanceKind;
  provider: string | null;
  cost: number | null;
  notes: string | null;
  next_due_on: string | null;
}

export interface ValuePoint {
  watch_id: string;
  value: number;
  recorded_at: string;
}

export interface WishlistItem {
  id: string;
  brand: string;
  model: string;
  reference_number: string | null;
  target_price: number | null;
  priority: 1 | 2 | 3;
  notes: string | null;
  acquired_at: string | null;
  created_at: string;
}

export interface Passport {
  id: string;
  brand: string;
  model: string;
  reference_number: string | null;
  year_of_production: number | null;
  movement: string | null;
  caliber?: string | null;
  case_diameter_mm: number | null;
  lug_to_lug_mm: number | null;
  lug_width_mm: number | null;
  case_material: string | null;
  dial_color: string | null;
  bracelet_material: string | null;
  bracelet_type: string | null;
  condition: string | null;
  box_papers_status: string | null;
  owner_username: string | null;
  owner_is_public: boolean;
  owner_accepts_messages: boolean;
  is_owner: boolean;
  listing: Listing | null;
  service_count: number;
  last_service_on: string | null;
  wear_count: number;
  photos: Pick<Photo, 'storage_path' | 'photo_type' | 'is_main_photo'>[];
}

export interface PublicCollection {
  id: string;
  username: string;
  profile_picture_url: string | null;
  created_at: string | null;
  is_public: boolean;
  accepts_messages: boolean;
  watches: {
    id: string;
    brand: string;
    model: string;
    reference_number: string | null;
    year_of_production: number | null;
    kind: ListingKind | null;
    sale_price: number | null;
    main_photo_path: string | null;
  }[];
}

export interface GalleryShot {
  id: string;
  url: string;
  thumb: string;
  watch_id: string;
  brand: string;
  model: string;
  username: string | null;
  wrist_size_cm: number | null;
  worn_on: string | null;
  created_at: string;
  is_mine: boolean;
  likes: number;
  liked: boolean;
  fit: PhotoFit;
}

export type FitChoice = 'small' | 'perfect' | 'large';
/** Votes « Au poignet ? » d'une photo, et le vote du membre connecté. */
export interface PhotoFit { small: number; perfect: number; large: number; mine: FitChoice | null }

export interface WearStreak {
  today: string;
  /** none : jamais noté · done : noté aujourd'hui · open : à noter aujourd'hui (rattrapage possible) · paused : en pause */
  status: 'none' | 'done' | 'open' | 'paused';
  current: number;
  best: number;
  paused_length: number;
  last_day: string | null;
  catch_up: string[];
  next_milestone: number | null;
  badges: { days: number; earned_on: string }[];
  logged_today: boolean;
  photo_today: boolean;
  photos: number;
  photo_badges: number[];
  next_photo_milestone: number | null;
}

export interface FitRankingRow {
  brand: string; model: string; votes: number; perfect_pct: number; small_pct: number; large_pct: number;
  photos: number; photo_storage_path: string | null; case_diameter_mm: number | null; lug_to_lug_mm: number | null;
}

export interface Subscription {
  status: string;
  current_period_end: string | null;
  cancel_at_period_end: boolean;
}

/* ---------- Marché ---------- */

export type ListingKind = 'sale' | 'exchange';

export interface Listing {
  kind: ListingKind;
  price: number | null;
  city: string | null;
  note: string | null;
  listed_at: string | null;
}

export interface MarketItem {
  watch_id: string;
  brand: string;
  model: string;
  reference_number: string | null;
  year_of_production: number | null;
  case_diameter_mm: number | null;
  condition: string | null;
  box_papers_status: string | null;
  kind: ListingKind;
  sale_price: number | null;
  sale_city: string | null;
  listed_at: string | null;
  main_photo_path: string | null;
  seller_username: string;
  seller_is_public: boolean;
  is_mine: boolean | null;
}

export interface MarketFilters {
  query: string;
  brand: string;
  kind: '' | ListingKind;
  minPrice: string;
  maxPrice: string;
  condition: string;
  boxPapers: string;
  size: '' | 'small' | 'medium' | 'large';
  sort: 'recent' | 'price_asc' | 'price_desc';
}

export interface MarketFilterOptions { brands: string[]; conditions: string[]; box_papers: string[]; count: number }

/* ---------- Messagerie ---------- */

export interface ConversationSummary {
  conversation_id: string;
  other_username: string | null;
  other_avatar_url: string | null;
  other_is_public: boolean;
  watch_id: string | null;
  watch_brand: string | null;
  watch_model: string | null;
  watch_photo_path: string | null;
  watch_kind: ListingKind | null;
  watch_sale_price: number | null;
  last_message: string | null;
  last_message_at: string | null;
  last_from_me: boolean | null;
  unread_count: number;
  blocked_by_me: boolean;
}

export interface Message {
  id: string;
  conversation_id: string;
  sender_id: string;
  content: string;
  created_at: string;
}
