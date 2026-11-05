.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_72ed80:near
extern unk_c87b14:byte
extern unk_c87b18:byte
extern unk_c87b30:byte
extern unk_c87b34:byte
extern unk_c87bd0:byte
public _sub_72F870
public loc_72f8bc
.text segment byte public use32 'CODE'
_sub_72F870:
mov eax, dword ptr [esp + 4]
push esi
push eax
mov ecx, offset unk_c87bd0
call near ptr sub_72ed80
mov edx, dword ptr [eax - 010h]
mov esi, dword ptr ds:[unk_c87b34]
movsx ecx, word ptr [eax - 0Ah]
add edx, 010h
add esi, edx
mov dword ptr ds:[unk_c87b34], esi
mov esi, dword ptr ds:[unk_c87b30]
inc esi
cmp ecx, -1
mov dword ptr ds:[unk_c87b30], esi
je short loc_72f8bc
mov esi, dword ptr ds:[unk_c87b18]
add dword ptr [esi + ecx*4], edx
mov edx, dword ptr ds:[unk_c87b14]
inc dword ptr [edx + ecx*4]
loc_72f8bc:
pop esi
ret
db 090h,090h
.text ends
end
