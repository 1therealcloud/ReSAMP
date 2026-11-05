.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16GetFrameNodeNameP7RwFrame:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern unk_b5f87c:byte
public sub_4d6340
public loc_4d6365
.text segment byte public use32 'CODE'
sub_4d6340:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 010h]
push eax
call near ptr _Z16GetFrameNodeNameP7RwFrame
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov ecx, dword ptr [esp + 014h]
add esp, 8
cmp eax, ecx
jne short loc_4d6365
mov dword ptr ds:[unk_b5f87c], esi
loc_4d6365:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
