# Seeds are idempotent — safe to re-run at any time.
# image_url values use the same root-relative paths that the Next.js app
# serves from public/inventory/ so browser fetches resolve without proxying.

INVENTORY = [
  { garment_type: "Digital Camo Field Jacket",       image_url: "/inventory/digital-camo-field-jacket.webp" },
  { garment_type: "Black Tube Top",                  image_url: "/inventory/black-tube-top.webp" },
  { garment_type: "Navy Work Jacket",                image_url: "/inventory/navy-work-jacket.webp" },
  { garment_type: "Blush Lace Party Dress",          image_url: "/inventory/blush-lace-party-dress.png" },
  { garment_type: "Woodland Camo Cargo Pants",       image_url: "/inventory/woodland-camo-cargo-pants.webp" },
  { garment_type: "Oversized Blue Plaid Flannel",    image_url: "/inventory/oversized-blue-plaid-flannel.webp" },
  { garment_type: "Digital Camo Tactical Pants",     image_url: "/inventory/digital-camo-tactical-pants.webp" },
  { garment_type: "Black Lace Up Cropped Tee",       image_url: "/inventory/black-lace-up-cropped-tee.png" },
  { garment_type: "Black Gothic Mesh Top",           image_url: "/inventory/black-gothic-mesh-top.png" },
  { garment_type: "Black Lace Trim Mesh Top",        image_url: "/inventory/black-lace-trim-mesh-top.png" },
  { garment_type: "Red Plaid Mini Skirt",            image_url: "/inventory/red-plaid-mini-skirt.png" },
  { garment_type: "Black Chain Mini Skirt",          image_url: "/inventory/black-chain-mini-skirt.png" },
  { garment_type: "Black Lace Up Flare Pants",       image_url: "/inventory/black-lace-up-flare-pants.png" },
  { garment_type: "Black Draped Off Shoulder Dress", image_url: "/inventory/black-draped-off-shoulder-dress.png" },
  { garment_type: "Red Satin Cocktail Dress",        image_url: "/inventory/red-satin-cocktail-dress.png" },
  { garment_type: "Blush Lace Cocktail Dress",       image_url: "/inventory/blush-lace-cocktail-dress.png" },
  { garment_type: "Silver Draped Cocktail Dress",    image_url: "/inventory/silver-draped-cocktail-dress.png" },
  { garment_type: "Brown Plaid Flannel Shirt",       image_url: "/inventory/brown-plaid-flannel-shirt.webp" },
  { garment_type: "Olive Field Jacket",              image_url: "/inventory/olive-field-jacket.webp" },
  { garment_type: "Red Buffalo Plaid Flannel",       image_url: "/inventory/red-buffalo-plaid-flannel.webp" },
  { garment_type: "Floral Smocked Sundress",         image_url: "/inventory/floral-smocked-sundress.png" },
  { garment_type: "Olive Fleece Sweatshirt",         image_url: "/inventory/olive-fleece-sweatshirt.png" },
  { garment_type: "Light Wash Straight Jeans",       image_url: "/inventory/light-wash-straight-jeans.png" },
  { garment_type: "Beige Trench Coat",               image_url: "/inventory/beige-trench-coat.png" },
  { garment_type: "Light Blue Button Up Shirt",      image_url: "/inventory/light-blue-button-up-shirt.png" },
  { garment_type: "Beige Cargo Joggers",             image_url: "/inventory/beige-cargo-joggers.png" },
  { garment_type: "Taupe Linen Button Up",           image_url: "/inventory/taupe-linen-button-up.png" },
  { garment_type: "Beige Plaid Midi Skirt",          image_url: "/inventory/beige-plaid-midi-skirt.png" },
  { garment_type: "White Classic Tshirt",            image_url: "/inventory/white-classic-tshirt.png" },
  { garment_type: "Heather Gray Classic Tshirt",     image_url: "/inventory/heather-gray-classic-tshirt.png" },
  { garment_type: "Black Classic Tshirt",            image_url: "/inventory/black-classic-tshirt.png" },
  { garment_type: "Sky Blue Classic Tshirt",         image_url: "/inventory/sky-blue-classic-tshirt.png" },
  { garment_type: "Sage Classic Tshirt",             image_url: "/inventory/sage-classic-tshirt.png" },
  { garment_type: "Blush Classic Tshirt",            image_url: "/inventory/blush-classic-tshirt.png" },
  { garment_type: "Lavender Classic Tshirt",         image_url: "/inventory/lavender-classic-tshirt.png" },
  { garment_type: "Cream Classic Tshirt",            image_url: "/inventory/cream-classic-tshirt.png" },
  { garment_type: "Red Classic Tshirt",              image_url: "/inventory/red-classic-tshirt.png" },
  { garment_type: "Rose Classic Tshirt",             image_url: "/inventory/rose-classic-tshirt.png" },
  { garment_type: "Yellow Classic Tshirt",           image_url: "/inventory/yellow-classic-tshirt.png" },
  { garment_type: "Forest Green Classic Tshirt",     image_url: "/inventory/forest-green-classic-tshirt.png" },
  { garment_type: "Olive Utility Overshirt",         image_url: "/inventory/olive-utility-overshirt.jpg" },
  { garment_type: "Woodland Camo Overshirt",         image_url: "/inventory/woodland-camo-overshirt.jpg" },
  { garment_type: "Guns N Roses Graphic Tee",        image_url: "/inventory/guns-n-roses-graphic-tee.webp" },
  { garment_type: "Multicam Ruched Long Sleeve Top", image_url: "/inventory/multicam-ruched-long-sleeve-top.jpg" },
  { garment_type: "White Hanging Tee",               image_url: "/inventory/white-hanging-tee.jpg" },
  { garment_type: "Brown Plaid Work Shirt",          image_url: "/inventory/brown-plaid-work-shirt.webp" },
  { garment_type: "Black Hanging Tee",               image_url: "/inventory/black-hanging-tee.jpg" },
  { garment_type: "Denim Button Up Shirt",           image_url: "/inventory/denim-button-up-shirt.jpg" },
  { garment_type: "Nirvana Graphic Tee",             image_url: "/inventory/nirvana-graphic-tee.webp" },
  { garment_type: "Desert Camo Cargo Pants",         image_url: "/inventory/desert-camo-cargo-pants.webp" },
].freeze

INVENTORY.each do |attrs|
  Garment.find_or_create_by!(garment_type: attrs[:garment_type]) do |g|
    g.image_url           = attrs[:image_url]
    g.is_global_inventory = true
    g.measurements        = {}
  end
end

puts "Seeded #{Garment.where(is_global_inventory: true).count} global inventory items."
