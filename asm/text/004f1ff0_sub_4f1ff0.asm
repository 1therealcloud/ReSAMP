.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESmoothFadeThread:byte
extern sub_4eea50:near
public sub_4f1ff0
public loc_4f201d
public loc_4f203a
.text segment byte public use32 'CODE'
sub_4f1ff0:
push esi
mov esi, ecx
cmp dword ptr [esi + 060074h], -5
jne short loc_4f201d
mov eax, dword ptr [esi + 8]
push eax
mov ecx, offset AESmoothFadeThread
call near ptr sub_4eea50
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 048h]
mov dword ptr [esi + 060074h], 0FFFFFFFAh
loc_4f201d:
cmp dword ptr [esi + 060074h], -6
jne short loc_4f203a
mov eax, dword ptr [esi + 06006Ch]
test eax, eax
je short loc_4f203a
mov dword ptr [esi + 060074h], 0FFFFFFFEh
loc_4f203a:
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
