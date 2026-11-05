.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aBedroom_beds:byte
extern aBedroom_drawer:byte
extern aBedroom_tables:byte
extern aBedroom_wardro:byte
extern aKitchen_microw:byte
extern aKitchen_toaste:byte
extern aKitchen_tvs:byte
extern aKitchen_unit_c:byte
extern aKitchen_unit_f:byte
extern aKitchen_unit_l:byte
extern aKitchen_unit_m:byte
extern aKitchen_unit_o:byte
extern aKitchen_unit_r:byte
extern aKitchen_unit_s:byte
extern aKitchen_unit_w:byte
extern aLounge_chairs:byte
extern aLounge_console:byte
extern aLounge_hifi_ta:byte
extern aLounge_hifis:byte
extern aLounge_lamps:byte
extern aLounge_sofas:byte
extern aLounge_tables:byte
extern aLounge_tvs:byte
extern aLounge_tvstand:byte
extern aLounge_videos:byte
extern aMisc_clothes:byte
extern aMisc_food:byte
extern aMisc_lights:byte
extern aMisc_magazines:byte
extern aMisc_plants:byte
extern aMisc_plates:byte
extern aMisc_rugs:byte
extern aOffice_chairs:byte
extern aOffice_desks:byte
extern aOffice_filingc:byte
extern aOffice_waterco:byte
extern aShop_baskets:byte
extern aShop_checkouts:byte
extern aShop_lights:byte
extern aShop_unit1_l:byte
extern aShop_unit1_m:byte
extern aShop_unit1_r:byte
extern aShop_unit2_l:byte
extern aShop_unit2_m:byte
extern aShop_unit2_r:byte
extern aShop_unit3_l:byte
extern aShop_unit3_m:byte
extern aShop_unit3_r:byte
extern aShop_unit4_l:byte
extern aShop_unit4_m:byte
extern aShop_unit4_r:byte
public sub_5bfbf0
public loc_5bfd04
public loc_5bfd20
public loc_5bfd3c
public loc_5bfd58
public loc_5bff7a
public loc_5bff84
public loc_5bff96
public loc_5bffa0
public loc_5bffb2
public loc_5bffbc
public loc_5bffce
public loc_5bffd8
public loc_5bffea
public loc_5bfff4
public loc_5c0006
public loc_5c000d
public loc_5c001f
public loc_5c0029
public loc_5c003b
public loc_5c0045
public loc_5c0057
public loc_5c0061
public loc_5c0073
public loc_5c007d
public loc_5c008f
public loc_5c0099
.text segment byte public use32 'CODE'
sub_5bfbf0:
mov eax, dword ptr [esp + 4]
push esi
push edi
mov edi, offset aShop_unit1_l
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
je near ptr loc_5c0006
mov edi, offset aShop_unit1_r
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
je near ptr loc_5c001f
mov edi, offset aShop_unit1_m
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
je near ptr loc_5c003b
mov edi, offset aShop_unit2_l
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
je near ptr loc_5c0057
mov edi, offset aShop_unit2_r
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
je near ptr loc_5c0073
mov edi, offset aShop_unit2_m
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
je near ptr loc_5c008f
mov edi, offset aShop_unit3_l
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
je near ptr loc_5bff7a
mov edi, offset aShop_unit3_r
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
je near ptr loc_5bff96
mov edi, offset aShop_unit3_m
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
je near ptr loc_5bffb2
mov edi, offset aShop_unit4_l
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
je near ptr loc_5bffce
mov edi, offset aShop_unit4_r
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
je near ptr loc_5bffea
mov edi, offset aShop_unit4_m
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
jne short loc_5bfd04
pop edi
mov eax, 0Bh
pop esi
ret 4
loc_5bfd04:
mov edi, offset aShop_checkouts
mov esi, eax
mov ecx, 0Fh
xor edx, edx
repe cmpsb
jne short loc_5bfd20
pop edi
mov eax, 0Ch
pop esi
ret 4
loc_5bfd20:
mov edi, offset aShop_baskets
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
jne short loc_5bfd3c
pop edi
mov eax, 0Dh
pop esi
ret 4
loc_5bfd3c:
mov edi, offset aShop_lights
mov esi, eax
mov ecx, 0Ch
xor edx, edx
repe cmpsb
jne short loc_5bfd58
pop edi
mov eax, 0Eh
pop esi
ret 4
loc_5bfd58:
mov edi, offset aOffice_desks
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
je near ptr loc_5c0006
mov edi, offset aOffice_chairs
mov esi, eax
mov ecx, 0Eh
xor edx, edx
repe cmpsb
je near ptr loc_5c001f
mov edi, offset aOffice_waterco
mov esi, eax
mov ecx, 014h
xor edx, edx
repe cmpsb
je near ptr loc_5c003b
mov edi, offset aOffice_filingc
mov esi, eax
mov ecx, 012h
xor edx, edx
repe cmpsb
je near ptr loc_5c0057
mov edi, offset aLounge_sofas
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
je near ptr loc_5c0006
mov edi, offset aLounge_chairs
mov esi, eax
mov ecx, 0Eh
xor edx, edx
repe cmpsb
je near ptr loc_5c001f
mov edi, offset aLounge_tvstand
mov esi, eax
mov ecx, 010h
xor edx, edx
repe cmpsb
je near ptr loc_5c003b
mov edi, offset aLounge_tvs
mov esi, eax
mov ecx, 0Bh
xor edx, edx
repe cmpsb
je near ptr loc_5c0057
mov edi, offset aLounge_tables
mov esi, eax
mov ecx, 0Eh
xor edx, edx
repe cmpsb
je near ptr loc_5c0073
mov edi, offset aLounge_lamps
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
je near ptr loc_5c008f
mov edi, offset aLounge_hifi_ta
mov esi, eax
mov ecx, 013h
xor edx, edx
repe cmpsb
je near ptr loc_5bff7a
mov edi, offset aLounge_videos
mov esi, eax
mov ecx, 0Eh
xor edx, edx
repe cmpsb
je near ptr loc_5bff96
mov edi, offset aLounge_hifis
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
je near ptr loc_5bffb2
mov edi, offset aLounge_console
mov esi, eax
mov ecx, 010h
xor edx, edx
repe cmpsb
je near ptr loc_5bffce
mov edi, offset aBedroom_beds
mov esi, eax
mov ecx, 0Dh
xor edx, edx
repe cmpsb
je near ptr loc_5c0006
mov edi, offset aBedroom_tables
mov esi, eax
mov ecx, 0Fh
xor edx, edx
repe cmpsb
je near ptr loc_5c001f
mov edi, offset aBedroom_drawer
mov esi, eax
mov ecx, 010h
xor edx, edx
repe cmpsb
je near ptr loc_5c003b
mov edi, offset aBedroom_wardro
mov esi, eax
mov ecx, 012h
xor edx, edx
repe cmpsb
je near ptr loc_5c0057
mov edi, offset aKitchen_unit_l
mov esi, eax
mov ecx, 0Fh
xor edx, edx
repe cmpsb
je near ptr loc_5c0006
mov edi, offset aKitchen_unit_m
mov esi, eax
mov ecx, 0Fh
xor edx, edx
repe cmpsb
je near ptr loc_5c001f
mov edi, offset aKitchen_unit_r
mov esi, eax
mov ecx, 0Fh
xor edx, edx
repe cmpsb
je near ptr loc_5c003b
mov edi, offset aKitchen_unit_s
mov esi, eax
mov ecx, 013h
xor edx, edx
repe cmpsb
je near ptr loc_5c0057
mov edi, offset aKitchen_unit_f
mov esi, eax
mov ecx, 015h
xor edx, edx
repe cmpsb
je near ptr loc_5c0073
mov edi, offset aKitchen_unit_o
mov esi, eax
mov ecx, 013h
xor edx, edx
repe cmpsb
je near ptr loc_5c008f
mov edi, offset aKitchen_unit_w
mov esi, eax
mov ecx, 015h
xor edx, edx
repe cmpsb
jne short loc_5bff84
loc_5bff7a:
pop edi
mov eax, 6
pop esi
ret 4
loc_5bff84:
mov edi, offset aKitchen_unit_c
mov esi, eax
mov ecx, 015h
xor edx, edx
repe cmpsb
jne short loc_5bffa0
loc_5bff96:
pop edi
mov eax, 7
pop esi
ret 4
loc_5bffa0:
mov edi, offset aKitchen_microw
mov esi, eax
mov ecx, 013h
xor edx, edx
repe cmpsb
jne short loc_5bffbc
loc_5bffb2:
pop edi
mov eax, 8
pop esi
ret 4
loc_5bffbc:
mov edi, offset aKitchen_toaste
mov esi, eax
mov ecx, 011h
xor edx, edx
repe cmpsb
jne short loc_5bffd8
loc_5bffce:
pop edi
mov eax, 9
pop esi
ret 4
loc_5bffd8:
mov edi, offset aKitchen_tvs
mov esi, eax
mov ecx, 0Ch
xor edx, edx
repe cmpsb
jne short loc_5bfff4
loc_5bffea:
pop edi
mov eax, 0Ah
pop esi
ret 4
loc_5bfff4:
mov edi, offset aMisc_plants
mov esi, eax
mov ecx, 0Ch
xor edx, edx
repe cmpsb
jne short loc_5c000d
loc_5c0006:
pop edi
xor eax, eax
pop esi
ret 4
loc_5c000d:
mov edi, offset aMisc_lights
mov esi, eax
mov ecx, 0Ch
xor edx, edx
repe cmpsb
jne short loc_5c0029
loc_5c001f:
pop edi
mov eax, 1
pop esi
ret 4
loc_5c0029:
mov edi, offset aMisc_rugs
mov esi, eax
mov ecx, 0Ah
xor edx, edx
repe cmpsb
jne short loc_5c0045
loc_5c003b:
pop edi
mov eax, 2
pop esi
ret 4
loc_5c0045:
mov edi, offset aMisc_plates
mov esi, eax
mov ecx, 0Ch
xor edx, edx
repe cmpsb
jne short loc_5c0061
loc_5c0057:
pop edi
mov eax, 3
pop esi
ret 4
loc_5c0061:
mov edi, offset aMisc_food
mov esi, eax
mov ecx, 0Ah
xor edx, edx
repe cmpsb
jne short loc_5c007d
loc_5c0073:
pop edi
mov eax, 4
pop esi
ret 4
loc_5c007d:
mov edi, offset aMisc_magazines
mov esi, eax
mov ecx, 0Fh
xor edx, edx
repe cmpsb
jne short loc_5c0099
loc_5c008f:
pop edi
mov eax, 5
pop esi
ret 4
loc_5c0099:
mov esi, eax
xor eax, eax
mov edi, offset aMisc_clothes
mov ecx, 0Dh
repe cmpsb
setne al
pop edi
pop esi
dec eax
and eax, 7
dec eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
