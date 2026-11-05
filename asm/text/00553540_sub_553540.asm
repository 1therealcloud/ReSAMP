.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PC_Scratch:byte
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern sub_407260:near
extern unk_c8e0cc:byte
extern unk_c8e0d0:byte
extern unk_c8e0d4:byte
extern unk_c8e0d8:byte
public sub_553540
public loc_5535a7
.text segment byte public use32 'CODE'
sub_553540:
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push esi
mov eax, edx
and eax, 0Fh
shl eax, 4
mov esi, ecx
and esi, 0Fh
add eax, esi
lea esi, [eax + eax*2]
xor eax, eax
cmp ecx, eax
lea esi, [esi*4 + _ZN6CWorld17ms_aRepeatSectorsE]
jl short loc_5535a7
cmp edx, eax
jl short loc_5535a7
cmp ecx, 078h
jge short loc_5535a7
cmp edx, 078h
jge short loc_5535a7
push edx
push ecx
call near ptr sub_407260
lea ecx, [esi + 8]
mov dword ptr ds:[unk_c8e0d0], esi
add esi, 4
add esp, 8
mov dword ptr ds:[PC_Scratch], eax
add eax, 4
mov dword ptr ds:[unk_c8e0d4], esi
mov dword ptr ds:[unk_c8e0cc], ecx
mov dword ptr ds:[unk_c8e0d8], eax
pop esi
ret
loc_5535a7:
lea edx, [esi + 8]
mov dword ptr ds:[unk_c8e0d0], esi
add esi, 4
mov dword ptr ds:[unk_c8e0d4], esi
mov dword ptr ds:[PC_Scratch], eax
mov dword ptr ds:[unk_c8e0cc], edx
mov dword ptr ds:[unk_c8e0d8], eax
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
