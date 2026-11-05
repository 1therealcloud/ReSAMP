.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern _ZN10CStreaming20ms_pEndRequestedListE:byte
extern _ZN10CStreaming22ms_pStartRequestedListE:byte
extern _ZN14CStreamingInfo13ms_pArrayBaseE:byte
extern unk_8e4af8:byte
extern unk_8e4b38:byte
public sub_407ad0
public loc_407ae4
public loc_407af3
public loc_407b00
public loc_407b35
public loc_407b42
public loc_407b51
public loc_407b59
public loc_407b60
public loc_407b84
public loc_407ba4
public loc_407bb4
.text segment byte public use32 'CODE'
sub_407ad0:
mov eax, dword ptr ds:[_ZN10CStreaming22ms_pStartRequestedListE]
mov ax, word ptr [eax]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
push esi
push edi
jne short loc_407ae4
xor esi, esi
jmp short loc_407af3
loc_407ae4:
mov edx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
movsx eax, ax
lea ecx, [eax + eax*4]
lea esi, [edx + ecx*4]
loc_407af3:
cmp esi, dword ptr ds:[_ZN10CStreaming20ms_pEndRequestedListE]
mov edi, dword ptr [esp + 0Ch]
je short loc_407b59
nop
loc_407b00:
mov ecx, esi
sub ecx, offset _ZN10CStreaming16ms_aInfoForModelE
mov eax, 066666667h
imul ecx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
cmp edx, 04E20h
jge short loc_407b35
mov ecx, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx]
call dword ptr [edx + 038h]
cmp eax, edi
je near ptr loc_407bb4
loc_407b35:
mov si, word ptr [esi]
cmp si, -1
jne short loc_407b42
xor esi, esi
jmp short loc_407b51
loc_407b42:
mov ecx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
movsx eax, si
lea eax, [eax + eax*4]
lea esi, [ecx + eax*4]
loc_407b51:
cmp esi, dword ptr ds:[_ZN10CStreaming20ms_pEndRequestedListE]
jne short loc_407b00
loc_407b59:
mov esi, offset unk_8e4af8
mov edi, edi
loc_407b60:
mov eax, dword ptr [esi - 098h]
cmp eax, -1
je short loc_407b84
cmp eax, 04E20h
jge short loc_407b84
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 038h]
cmp eax, edi
je short loc_407bb4
loc_407b84:
mov eax, dword ptr [esi]
cmp eax, -1
je short loc_407ba4
cmp eax, 04E20h
jge short loc_407ba4
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 038h]
cmp eax, edi
je short loc_407bb4
loc_407ba4:
add esi, 4
cmp esi, offset unk_8e4b38
jl short loc_407b60
pop edi
xor al, al
pop esi
ret
loc_407bb4:
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
