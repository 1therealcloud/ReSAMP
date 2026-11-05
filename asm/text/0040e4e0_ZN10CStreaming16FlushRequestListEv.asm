.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming13FlushChannelsEv:near
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern _ZN10CStreaming20ms_pEndRequestedListE:byte
extern _ZN10CStreaming22ms_pStartRequestedListE:byte
extern _ZN14CStreamingInfo13ms_pArrayBaseE:byte
public _ZN10CStreaming16FlushRequestListEv
public loc_40e4f2
public loc_40e501
public loc_40e510
public loc_40e51d
public loc_40e52c
public loc_40e558
.text segment byte public use32 'CODE'
_ZN10CStreaming16FlushRequestListEv:
mov eax, dword ptr ds:[_ZN10CStreaming22ms_pStartRequestedListE]
mov ax, word ptr [eax]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_40e4f2
xor ecx, ecx
jmp short loc_40e501
loc_40e4f2:
mov edx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
movsx eax, ax
lea ecx, [eax + eax*4]
lea ecx, [edx + ecx*4]
loc_40e501:
cmp ecx, dword ptr ds:[_ZN10CStreaming20ms_pEndRequestedListE]
je short loc_40e558
push esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_40e510:
mov ax, word ptr [ecx]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_40e51d
xor esi, esi
jmp short loc_40e52c
loc_40e51d:
mov edx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
movsx eax, ax
lea eax, [eax + eax*4]
lea esi, [edx + eax*4]
loc_40e52c:
sub ecx, offset _ZN10CStreaming16ms_aInfoForModelE
mov eax, 066666667h
imul ecx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
push edx
call near ptr _ZN10CStreaming11RemoveModelEi
mov eax, dword ptr ds:[_ZN10CStreaming20ms_pEndRequestedListE]
add esp, 4
cmp esi, eax
mov ecx, esi
jne short loc_40e510
pop esi
loc_40e558:
jmp near ptr _ZN10CStreaming13FlushChannelsEv
db 090h,090h,090h
.text ends
end
