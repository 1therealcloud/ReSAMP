.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern unk_ba67f4:byte
extern unk_ba67f8:byte
public sub_4f3250
public loc_4f3283
public loc_4f32a6
public loc_4f32ad
.text segment byte public use32 'CODE'
sub_4f3250:
push esi
mov esi, ecx
mov cx, word ptr [esi + 6]
test cx, cx
je short loc_4f32ad
mov al, byte ptr ds:[unk_ba67f8]
test al, al
jl short loc_4f32ad
cmp al, 1
jle short loc_4f3283
cmp al, 2
jne short loc_4f32ad
mov eax, dword ptr ds:[unk_ba67f4]
movzx ecx, cx
inc eax
xor edx, edx
div ecx
pop esi
mov eax, edx
mov dword ptr ds:[unk_ba67f4], eax
ret
loc_4f3283:
movzx edx, cx
dec edx
push edx
push 0
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
xor ecx, ecx
mov cx, word ptr [esi + 6]
add esp, 8
cmp cx, 1
jbe short loc_4f32a6
cmp eax, dword ptr ds:[unk_ba67f4]
je short loc_4f3283
loc_4f32a6:
mov dword ptr ds:[unk_ba67f4], eax
pop esi
ret
loc_4f32ad:
or eax, 0FFFFFFFFh
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
