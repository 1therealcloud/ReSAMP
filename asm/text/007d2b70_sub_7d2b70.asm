.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7debd0:near
extern sub_7dec70:near
public sub_7d2b70
public loc_7d2b89
.text segment byte public use32 'CODE'
sub_7d2b70:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 0ACh]
test eax, eax
je short loc_7d2b89
push eax
push esi
call near ptr sub_7dec70
add esp, 8
loc_7d2b89:
mov eax, dword ptr [esp + 0Ch]
push eax
push esi
mov dword ptr [esi + 0B0h], eax
call near ptr sub_7debd0
mov dword ptr [esi + 0ACh], eax
mov dword ptr [esi + 080h], eax
mov eax, dword ptr [esi + 0B0h]
add esp, 8
mov dword ptr [esi + 084h], eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
