.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CdStreamOpenPKcb:near
extern _ZN10CStreaming19ms_bLoadingBigModelE:byte
extern _ZN10CStreaming8ms_filesE:byte
extern _gta3ImgDescriptorNum:byte
extern _gtaIntImgDescriptorNum:byte
extern aModelsGta3_img:byte
extern aModelsGta_int_:byte
extern unk_8e4900:byte
extern unk_8e4904:byte
extern unk_8e4a84:byte
public _ZN10CStreaming13InitImageListEv
public loc_4083d0
public loc_4083f0
public loc_408402
public loc_408410
public loc_40842a
public loc_408440
public loc_408468
public loc_408480
.text segment byte public use32 'CODE'
_ZN10CStreaming13InitImageListEv:
mov eax, offset unk_8e4904
jmp short loc_4083d0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_4083d0:
mov byte ptr [eax - 02Ch], 0
mov dword ptr [eax], 0
add eax, 030h
cmp eax, offset unk_8e4a84
jl short loc_4083d0
push esi
push edi
xor edi, edi
mov eax, offset _ZN10CStreaming8ms_filesE
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4083f0:
cmp byte ptr [eax], 0
je short loc_40842a
add eax, 030h
inc edi
cmp eax, offset _ZN10CStreaming19ms_bLoadingBigModelE
jl short loc_4083f0
xor edi, edi
loc_408402:
mov dword ptr ds:[_gta3ImgDescriptorNum], edi
xor edi, edi
mov eax, offset _ZN10CStreaming8ms_filesE
nop
loc_408410:
cmp byte ptr [eax], 0
je short loc_408468
add eax, 030h
inc edi
cmp eax, offset _ZN10CStreaming19ms_bLoadingBigModelE
jl short loc_408410
xor eax, eax
pop edi
mov dword ptr ds:[_gtaIntImgDescriptorNum], eax
pop esi
ret
loc_40842a:
lea esi, [edi + edi*2]
shl esi, 4
mov eax, offset aModelsGta3_img
mov ecx, esi
sub ecx, eax
lea edx, [ecx + _ZN10CStreaming8ms_filesE]
nop
loc_408440:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_408440
push 0
push offset aModelsGta3_img
call near ptr _Z12CdStreamOpenPKcb
add esp, 8
mov dword ptr [esi + unk_8e4904], eax
mov byte ptr [esi + unk_8e4900], 1
jmp short loc_408402
loc_408468:
lea esi, [edi + edi*2]
shl esi, 4
mov eax, offset aModelsGta_int_
mov edx, esi
sub edx, eax
lea edx, [edx + _ZN10CStreaming8ms_filesE]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_408480:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_408480
push 0
push offset aModelsGta_int_
call near ptr _Z12CdStreamOpenPKcb
add esp, 8
mov dword ptr ds:[_gtaIntImgDescriptorNum], edi
pop edi
mov dword ptr [esi + unk_8e4904], eax
mov byte ptr [esi + unk_8e4900], 1
pop esi
ret
db 090h
.text ends
end
