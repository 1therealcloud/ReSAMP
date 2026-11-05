.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern _ZN10CStreaming20ms_pEndRequestedListE:byte
extern _ZN10CStreaming22ms_pStartRequestedListE:byte
extern _ZN14CStreamingInfo13ms_pArrayBaseE:byte
public _ZN10CStreaming16PurgeRequestListEv
public loc_40c1f4
public loc_40c203
public loc_40c210
public loc_40c237
public loc_40c245
public loc_40c254
public loc_40c25f
.text segment byte public use32 'CODE'
_ZN10CStreaming16PurgeRequestListEv:
mov eax, dword ptr ds:[_ZN10CStreaming20ms_pEndRequestedListE]
mov ax, word ptr [eax + 2]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
push esi
jne short loc_40c1f4
xor esi, esi
jmp short loc_40c203
loc_40c1f4:
mov edx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
movsx eax, ax
lea ecx, [eax + eax*4]
lea esi, [edx + ecx*4]
loc_40c203:
cmp esi, dword ptr ds:[_ZN10CStreaming22ms_pStartRequestedListE]
je short loc_40c25f
push edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_40c210:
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
jne short loc_40c237
xor edi, edi
jmp short loc_40c245
loc_40c237:
movsx eax, ax
lea ecx, [eax + eax*4]
mov eax, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
lea edi, [eax + ecx*4]
loc_40c245:
test byte ptr [esi + 6], 01Eh
jne short loc_40c254
push edx
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_40c254:
cmp edi, dword ptr ds:[_ZN10CStreaming22ms_pStartRequestedListE]
mov esi, edi
jne short loc_40c210
pop edi
loc_40c25f:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
