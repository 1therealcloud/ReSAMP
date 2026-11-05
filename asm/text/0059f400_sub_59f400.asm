.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CPtrNodeDoubleLinknwEj:near
extern _ZN6CWorld29ms_listObjectsWithControlCodeE:byte
public sub_59f400
public loc_59f415
public loc_59f417
public loc_59f43b
.text segment byte public use32 'CODE'
sub_59f400:
push esi
push 0Ch
mov esi, ecx
call near ptr _ZN18CPtrNodeDoubleLinknwEj
add esp, 4
test eax, eax
je short loc_59f415
mov dword ptr [eax], esi
jmp short loc_59f417
loc_59f415:
xor eax, eax
loc_59f417:
mov dword ptr [esi + 0138h], eax
mov dword ptr [eax + 8], 0
mov ecx, dword ptr ds:[_ZN6CWorld29ms_listObjectsWithControlCodeE]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr ds:[_ZN6CWorld29ms_listObjectsWithControlCodeE]
test ecx, ecx
pop esi
je short loc_59f43b
mov dword ptr [ecx + 8], eax
loc_59f43b:
mov dword ptr ds:[_ZN6CWorld29ms_listObjectsWithControlCodeE], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
