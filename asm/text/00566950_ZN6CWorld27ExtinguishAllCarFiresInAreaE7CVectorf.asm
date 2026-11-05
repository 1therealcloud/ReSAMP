.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN8CVehicle17ExtinguishCarFireEv:near
public _ZN6CWorld27ExtinguishAllCarFiresInAreaE7CVectorf
public loc_566980
public loc_5669ad
public loc_5669be
public loc_5669cf
public loc_566a18
public loc_566a1c
public loc_566a43
public loc_566a47
public loc_566a4f
public loc_566a57
.text segment byte public use32 'CODE'
_ZN6CWorld27ExtinguishAllCarFiresInAreaE7CVectorf:
sub esp, 010h
mov eax, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [eax + 8]
xor ecx, ecx
cmp edx, ecx
mov dword ptr [esp + 4], eax
mov dword ptr [esp + 0Ch], edx
mov dword ptr [esp + 8], ecx
jle near ptr loc_566a43
push ebx
push ebp
push esi
mov dword ptr [esp + 0Ch], ecx
push edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_566980:
mov edx, dword ptr [eax + 4]
cmp byte ptr [ecx + edx*1], 0
js near ptr loc_566a1c
mov ecx, dword ptr [eax]
add ecx, dword ptr [esp + 010h]
je near ptr loc_566a1c
mov eax, dword ptr [ecx + 014h]
test eax, eax
lea ebp, [eax + 030h]
jne near ptr loc_566a47
lea ebp, [ecx + 4]
lea ebx, [ecx + 4]
loc_5669ad:
test eax, eax
lea edi, [eax + 030h]
jne near ptr loc_566a4f
lea edi, [ecx + 4]
lea esi, [ecx + 4]
loc_5669be:
test eax, eax
lea edx, [eax + 030h]
jne near ptr loc_566a57
lea edx, [ecx + 4]
lea eax, [ecx + 4]
loc_5669cf:
fld dword ptr [esp + 02Ch]
fsub dword ptr [eax + 8]
fld dword ptr [esp + 02Ch]
fsub dword ptr [edx + 8]
fmulp st(1), st(0)
fld dword ptr [esp + 028h]
fsub dword ptr [esi + 4]
fld dword ptr [esp + 028h]
fsub dword ptr [edi + 4]
fmulp st(1), st(0)
faddp st(1), st(0)
fld dword ptr [esp + 024h]
fsub dword ptr [ebx]
fld dword ptr [esp + 024h]
fsub dword ptr [ebp]
fmulp st(1), st(0)
faddp st(1), st(0)
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 030h]
fcompp
fnstsw ax
test ah, 041h
jne short loc_566a18
call near ptr _ZN8CVehicle17ExtinguishCarFireEv
loc_566a18:
mov eax, dword ptr [esp + 014h]
loc_566a1c:
mov ecx, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 01Ch]
inc ecx
add esi, 0A18h
cmp ecx, edx
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 010h], esi
jl near ptr loc_566980
pop edi
pop esi
pop ebp
pop ebx
loc_566a43:
add esp, 010h
ret
loc_566a47:
lea ebx, [eax + 030h]
jmp near ptr loc_5669ad
loc_566a4f:
lea esi, [eax + 030h]
jmp near ptr loc_5669be
loc_566a57:
add eax, 030h
jmp near ptr loc_5669cf
db 090h
.text ends
end
