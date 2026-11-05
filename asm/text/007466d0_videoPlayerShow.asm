.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetClientRect@8:byte
extern __imp__SetFocus@4:byte
extern unk_c17054:byte
extern unk_c920e0:byte
public _videoPlayerShow
public loc_746735
.text segment byte public use32 'CODE'
_videoPlayerShow:
mov ecx, dword ptr ds:[unk_c17054]
mov edx, dword ptr [ecx]
sub esp, 010h
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push edx
call dword ptr ds:[__imp__GetClientRect@8]
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr ds:[unk_c920e0]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
push eax
call dword ptr [ecx + 09Ch]
test eax, eax
jl short loc_746735
mov edx, dword ptr ds:[unk_c17054]
mov edx, dword ptr [edx]
mov eax, dword ptr ds:[unk_c920e0]
mov ecx, dword ptr [eax]
push esi
push edx
push eax
call dword ptr [ecx + 07Ch]
mov esi, eax
mov eax, dword ptr ds:[unk_c17054]
mov ecx, dword ptr [eax]
push ecx
call dword ptr ds:[__imp__SetFocus@4]
mov eax, esi
pop esi
loc_746735:
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
