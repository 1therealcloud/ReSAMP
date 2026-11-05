.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c403d8:byte
public sub_707670
public loc_707690
public loc_70769a
public loc_70769e
.text segment byte public use32 'CODE'
sub_707670:
mov eax, dword ptr [ecx + 4]
test eax, eax
je short loc_70769e
mov edx, dword ptr ds:[unk_c403d8]
mov dword ptr ds:[unk_c403d8], eax
mov eax, dword ptr [ecx + 4]
push edi
mov edi, dword ptr [eax + 054h]
test edi, edi
je short loc_70769a
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_707690:
mov eax, dword ptr [eax + 054h]
mov edi, dword ptr [eax + 054h]
test edi, edi
jne short loc_707690
loc_70769a:
mov dword ptr [eax + 054h], edx
pop edi
loc_70769e:
mov dword ptr [ecx + 4], 0
mov dword ptr [ecx], 0
ret
db 090h,090h,090h,090h
.text ends
end
