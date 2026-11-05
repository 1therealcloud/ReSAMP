.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10C3dMarkers14PlaceMarkerSetEjtR7CVectorfhhhhtfs:near
extern unk_858c20:byte
extern unk_858c98:byte
public _ZN8CShadows21RenderIndicatorShadowEjhP9RwTextureP7CVectorffffs
public loc_70ccea
public loc_70ccee
public loc_70cd3c
public loc_70cd40
public loc_70cd8d
public loc_70cd95
.text segment byte public use32 'CODE'
_ZN8CShadows21RenderIndicatorShadowEjhP9RwTextureP7CVectorffffs:
sub esp, 0Ch
fld dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax]
fchs
mov edx, dword ptr [eax + 4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
mov eax, dword ptr [eax + 8]
fcomp dword ptr [esp + 01Ch]
mov dword ptr [esp + 8], eax
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov dword ptr [esp + 4], edx
fnstsw ax
test ah, 041h
jne short loc_70ccea
fld dword ptr [esp + 020h]
jmp short loc_70ccee
loc_70ccea:
fld dword ptr [esp + 01Ch]
loc_70ccee:
fmul dword ptr ds:[unk_858c98]
push esi
mov esi, dword ptr [esp + 014h]
push 0
push 03E4CCCCDh
push 0800h
push 0FFh
push 0
push 0
push 0FFh
push ecx
fstp dword ptr [esp]
lea ecx, [esp + 024h]
push ecx
push 1
push esi
call near ptr _ZN10C3dMarkers14PlaceMarkerSetEjtR7CVectorfhhhhtfs
fld dword ptr [esp + 050h]
fcomp dword ptr [esp + 04Ch]
add esp, 02Ch
fnstsw ax
test ah, 041h
jne short loc_70cd3c
fld dword ptr [esp + 024h]
jmp short loc_70cd40
loc_70cd3c:
fld dword ptr [esp + 020h]
loc_70cd40:
fmul dword ptr ds:[unk_858c20]
push 0
push 03E4CCCCDh
push 0800h
push 0FFh
push 0
push 0
push 0FFh
push ecx
fstp dword ptr [esp]
lea edx, [esp + 024h]
push edx
push 1
push esi
call near ptr _ZN10C3dMarkers14PlaceMarkerSetEjtR7CVectorfhhhhtfs
fld dword ptr [esp + 050h]
fcomp dword ptr [esp + 04Ch]
add esp, 02Ch
fnstsw ax
test ah, 041h
jne short loc_70cd8d
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 024h], eax
jmp short loc_70cd95
loc_70cd8d:
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 024h], ecx
loc_70cd95:
mov edx, dword ptr [esp + 024h]
push 0
push 03E4CCCCDh
push 0800h
push 0FFh
push 0
push 0
push 0FFh
push edx
lea eax, [esp + 024h]
push eax
push 1
push esi
call near ptr _ZN10C3dMarkers14PlaceMarkerSetEjtR7CVectorfhhhhtfs
add esp, 02Ch
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
