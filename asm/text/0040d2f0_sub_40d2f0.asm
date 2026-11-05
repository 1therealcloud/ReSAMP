.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CStreaming__ms_memoryUsed:byte
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern _ZN14CStreamingInfo13ms_pArrayBaseE:byte
extern _getTexDictionaryUsageCount:near
extern unk_8e4c5c:byte
extern unk_8e4c60:byte
public sub_40d2f0
public loc_40d307
public loc_40d316
public loc_40d330
public loc_40d359
public loc_40d368
public loc_40d3a9
public loc_40d3b7
public loc_40d3be
.text segment byte public use32 'CODE'
sub_40d2f0:
mov eax, dword ptr ds:[unk_8e4c5c]
mov ax, word ptr [eax + 2]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
push ebx
push ebp
push esi
push edi
jne short loc_40d307
xor esi, esi
jmp short loc_40d316
loc_40d307:
mov edx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
movsx eax, ax
lea ecx, [eax + eax*4]
lea esi, [edx + ecx*4]
loc_40d316:
cmp esi, dword ptr ds:[unk_8e4c60]
je near ptr loc_40d3b7
mov ebx, dword ptr [esp + 014h]
jmp short loc_40d330
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_40d330:
mov ecx, esi
sub ecx, offset _ZN10CStreaming16ms_aInfoForModelE
mov eax, 066666667h
imul ecx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
mov ax, word ptr [esi + 2]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov edi, edx
jne short loc_40d359
xor ebp, ebp
jmp short loc_40d368
loc_40d359:
mov edx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
movsx eax, ax
lea ecx, [eax + eax*4]
lea ebp, [edx + ecx*4]
loc_40d368:
cmp edi, 04E20h
jl short loc_40d3a9
cmp edi, 061A8h
jge short loc_40d3a9
test byte ptr [esi + 6], 020h
jne short loc_40d3a9
sub edi, 04E20h
push edi
call near ptr _getTexDictionaryUsageCount
add esp, 4
test eax, eax
jne short loc_40d3a9
add edi, 04E20h
push edi
call near ptr _ZN10CStreaming11RemoveModelEi
mov eax, dword ptr ds:[CStreaming__ms_memoryUsed]
add esp, 4
cmp eax, ebx
jl short loc_40d3be
loc_40d3a9:
cmp ebp, dword ptr ds:[unk_8e4c60]
mov esi, ebp
jne near ptr loc_40d330
loc_40d3b7:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_40d3be:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
