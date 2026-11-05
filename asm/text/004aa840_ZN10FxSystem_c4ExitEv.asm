.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CAEFireAudioEntity9TerminateEv:near
extern _ZdaPv:near
public _ZN10FxSystem_c4ExitEv
public loc_4aa850
public loc_4aa860
public loc_4aa86c
.text segment byte public use32 'CODE'
_ZN10FxSystem_c4ExitEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
mov cl, byte ptr [eax + 01Bh]
push edi
xor edi, edi
test cl, cl
jle short loc_4aa86c
loc_4aa850:
mov ecx, dword ptr [esi + 078h]
mov ecx, dword ptr [ecx + edi*4]
test ecx, ecx
je short loc_4aa860
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_4aa860:
mov eax, dword ptr [esi + 8]
movsx ecx, byte ptr [eax + 01Bh]
inc edi
cmp edi, ecx
jl short loc_4aa850
loc_4aa86c:
mov edx, dword ptr [esi + 078h]
push edx
call near ptr _ZdaPv
add esp, 4
pop edi
lea ecx, [esi + 07Ch]
pop esi
jmp near ptr _ZN18CAEFireAudioEntity9TerminateEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
