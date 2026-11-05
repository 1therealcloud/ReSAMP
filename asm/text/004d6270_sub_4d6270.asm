.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16GetFrameNodeNameP7RwFrame:near
extern strcasecmp:near
extern unk_b5f87c:byte
public sub_4d6270
public loc_4d6296
.text segment byte public use32 'CODE'
sub_4d6270:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 010h]
push eax
call near ptr _Z16GetFrameNodeNameP7RwFrame
mov ecx, dword ptr [esp + 010h]
push eax
push ecx
call near ptr strcasecmp
add esp, 0Ch
test eax, eax
jne short loc_4d6296
mov dword ptr ds:[unk_b5f87c], esi
loc_4d6296:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
