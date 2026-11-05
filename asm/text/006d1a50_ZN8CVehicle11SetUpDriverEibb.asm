.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPopulation11AddPedInCarEP8CVehiclebiibb:near
public _ZN8CVehicle11SetUpDriverEibb
public loc_6d1a8c
public loc_6d1a8e
.text segment byte public use32 'CODE'
_ZN8CVehicle11SetUpDriverEibb:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0460h]
test eax, eax
jne short loc_6d1a8e
cmp byte ptr [esi + 04A4h], 1
jne short loc_6d1a8c
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
push eax
push ecx
push 0
push edx
push 1
push esi
call near ptr _ZN11CPopulation11AddPedInCarEP8CVehiclebiibb
mov eax, dword ptr [esi + 0460h]
add esp, 018h
pop esi
ret 0Ch
loc_6d1a8c:
xor eax, eax
loc_6d1a8e:
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
