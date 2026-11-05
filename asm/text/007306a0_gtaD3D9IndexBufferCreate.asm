.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern sub_730270:near
extern unk_c87e48:byte
extern unk_c87e58:byte
extern unk_c87fc8:byte
public _gtaD3D9IndexBufferCreate
public loc_7306e9
public loc_7306eb
public loc_730700
public loc_730707
public loc_73071c
.text segment byte public use32 'CODE'
_gtaD3D9IndexBufferCreate:
mov ecx, dword ptr [esp + 4]
sub esp, 014h
dec ecx
mov eax, 051EB851Fh
imul ecx
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
push esi
lea esi, [edx + 1]
imul esi, esi, 064h
cmp edx, 010h
jge short loc_730707
lea eax, [edx + edx*2]
mov ecx, dword ptr [eax*8 + unk_c87e58]
test ecx, ecx
lea eax, [eax*8 + unk_c87e48]
je short loc_7306e9
dec dword ptr [eax + 0Ch]
mov edx, dword ptr [eax + 014h]
dec ecx
mov dword ptr [eax + 010h], ecx
mov eax, dword ptr [edx + ecx*4]
jmp short loc_7306eb
loc_7306e9:
xor eax, eax
loc_7306eb:
test eax, eax
mov ecx, dword ptr [esp + 024h]
mov dword ptr [ecx], eax
je short loc_73071c
mov ecx, dword ptr [eax]
lea edx, [esp + 4]
push edx
push eax
call dword ptr [ecx + 034h]
loc_730700:
xor eax, eax
pop esi
add esp, 014h
ret
loc_730707:
push esi
mov ecx, offset unk_c87fc8
call near ptr sub_730270
test eax, eax
mov ecx, dword ptr [esp + 024h]
mov dword ptr [ecx], eax
jne short loc_730700
loc_73071c:
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [eax]
push 0
push ecx
push 1
push 065h
push 8
lea ecx, [esi + esi*1]
push ecx
push eax
call dword ptr [edx + 06Ch]
pop esi
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
