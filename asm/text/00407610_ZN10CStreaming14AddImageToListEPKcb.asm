.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CdStreamOpenPKcb:near
extern _ZN10CStreaming19ms_bLoadingBigModelE:byte
extern _ZN10CStreaming8ms_filesE:byte
extern unk_8e4900:byte
extern unk_8e4904:byte
public _ZN10CStreaming14AddImageToListEPKcb
public loc_407618
public loc_40762c
public loc_407642
.text segment byte public use32 'CODE'
_ZN10CStreaming14AddImageToListEPKcb:
push edi
xor edi, edi
mov eax, offset _ZN10CStreaming8ms_filesE
loc_407618:
cmp byte ptr [eax], 0
je short loc_40762c
add eax, 030h
inc edi
cmp eax, offset _ZN10CStreaming19ms_bLoadingBigModelE
jl short loc_407618
xor eax, eax
pop edi
ret
loc_40762c:
push ebx
mov ebx, dword ptr [esp + 0Ch]
push esi
lea esi, [edi + edi*2]
shl esi, 4
lea edx, [esi + _ZN10CStreaming8ms_filesE]
mov eax, ebx
sub edx, ebx
loc_407642:
mov cl, byte ptr [eax]
mov byte ptr [eax + edx*1], cl
inc eax
test cl, cl
jne short loc_407642
push 0
push ebx
call near ptr _Z12CdStreamOpenPKcb
mov dword ptr [esi + unk_8e4904], eax
mov al, byte ptr [esp + 01Ch]
add esp, 8
mov byte ptr [esi + unk_8e4900], al
pop esi
pop ebx
mov eax, edi
pop edi
ret
db 090h,090h,090h
.text ends
end
