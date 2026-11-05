.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
public _ZN7CReplay19MarkEverythingAsNewEv
public loc_45d447
public loc_45d469
public loc_45d46e
public loc_45d483
public loc_45d4a0
public loc_45d4a4
.text segment byte public use32 'CODE'
_ZN7CReplay19MarkEverythingAsNewEv:
mov edx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov eax, dword ptr [edx + 8]
test eax, eax
push esi
je short loc_45d46e
mov esi, eax
imul esi, esi, 07C4h
push ebx
loc_45d447:
mov ecx, dword ptr [edx + 4]
mov bl, byte ptr [eax + ecx*1 - 1]
dec eax
sub esi, 07C4h
test bl, bl
js short loc_45d469
mov ecx, dword ptr [edx]
add ecx, esi
je short loc_45d469
and dword ptr [ecx + 0470h], 0FFFFDFFFh
loc_45d469:
test eax, eax
jne short loc_45d447
pop ebx
loc_45d46e:
mov esi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_45d4a4
mov edx, ecx
imul edx, edx, 0A18h
loc_45d483:
mov eax, dword ptr [esi + 4]
dec ecx
sub edx, 0A18h
test byte ptr [ecx + eax*1], 080h
jne short loc_45d4a0
mov eax, dword ptr [esi]
add eax, edx
je short loc_45d4a0
and byte ptr [eax + 042Bh], 0FBh
loc_45d4a0:
test ecx, ecx
jne short loc_45d483
loc_45d4a4:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
