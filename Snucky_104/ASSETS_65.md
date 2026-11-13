# Растровый UI оружейки

Источник: встроенная генерация изображений. Никакие декоративные поверхности UI не заменены процедурными геометрическими рисунками. Код только размещает растровые части и настоящий интерактивный текст/ползунок.

- assets/ui/gunshop_controls65.webp — новый сгенерированный атлас кнопок, карточки, трека/заполнения и таблички итога. Прозрачный фон. Исходный1536×1024 уменьшен до768×512 при подготовке игрового атласа, WebP90.
- assets/ui/gunshop_thumb65.webp — отдельная ручка54×54 из того же изображения.
- assets/ui/gunshop_frame62.webp — существующая рамка из присланной сборки, сохранена.

Промпт генерации: Production game UI texture atlas, exactly1536×1024, orthographic flat painted assets. Eight blank parts,2columns×4rows, each cell768×256,24px margins. Warm walnut, aged brass, charcoal/teal leather, restrained amber. Row1 normal and selected buttons; row2 item card and disabled button; row3 recessed slider track and amber fill; row4 round brass knob and total-price plaque. No text, numbers, guns, perspective or watermark.

Уточнение извлечения фона: remove only the outside background to genuine alpha; preserve opaque dark inner leather, full canvas, sprite coordinates, sizes and colors. No rearrangement. Числа, подписи, цены и количество отрисовываются шрифтом игры, поскольку зависят от баланса и выбранного товара.
