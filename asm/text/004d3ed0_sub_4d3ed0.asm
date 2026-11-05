.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14ms_aAnimationsE:byte
extern _ZN12CAnimManager16ms_numAnimationsE:byte
extern _ZN19CAnimBlendHierarchy8ShutdownEv:near
extern _ifpFilesAllocated:byte
extern unk_b5d4b0:byte
extern unk_b5d4b4:byte
extern unk_b5d4b8:byte
public sub_4d3ed0
public loc_4d3f00
public loc_4d3f2d
.text segment byte public use32 'CODE'
sub_4d3ed0:
mov ecx, dword ptr ds:[_ifpFilesAllocated]
dec ecx
mov eax, ecx
shl eax, 5
mov edx, dword ptr [eax + unk_b5d4b4]
mov dword ptr ds:[_ZN12CAnimManager16ms_numAnimationsE], edx
mov edx, dword ptr [eax + unk_b5d4b8]
push esi
xor esi, esi
test edx, edx
mov dword ptr ds:[_ifpFilesAllocated], ecx
jle short loc_4d3f2d
jmp short loc_4d3f00
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4d3f00:
mov eax, dword ptr [eax + unk_b5d4b4]
add eax, esi
lea ecx, [eax + eax*2]
lea ecx, [ecx*8 + _ZN12CAnimManager14ms_aAnimationsE]
call near ptr _ZN19CAnimBlendHierarchy8ShutdownEv
mov ecx, dword ptr ds:[_ifpFilesAllocated]
mov eax, ecx
shl eax, 5
mov edx, dword ptr [eax + unk_b5d4b8]
inc esi
cmp esi, edx
jl short loc_4d3f00
loc_4d3f2d:
shl ecx, 5
mov byte ptr [ecx + unk_b5d4b0], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
