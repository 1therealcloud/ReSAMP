.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPlaceable__getTopVector
public loc_41ccd7
.text segment byte public use32 'CODE'
CPlaceable__getTopVector:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_41ccd7
add eax, 010h
mov ecx, eax
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [ecx]
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
pop esi
ret 4
loc_41ccd7:
fld dword ptr [ecx + 010h]
mov eax, dword ptr [esp + 4]
fcos
fld dword ptr [ecx + 010h]
fsin
mov dword ptr [eax + 8], 0
fchs
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
