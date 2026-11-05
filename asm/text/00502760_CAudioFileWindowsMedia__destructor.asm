.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CAEWMADecoder@@6B@:byte
extern _ZN19CAEStreamingDecoderD2Ev:near
extern _eh_handler_502760:near
public _CAudioFileWindowsMedia__destructor
public loc_5027aa
.text segment byte public use32 'CODE'
_CAudioFileWindowsMedia__destructor:
push -1
push offset _eh_handler_502760
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset ??_7CAEWMADecoder@@6B@
mov al, byte ptr [esi + 8]
test al, al
mov dword ptr [esp + 010h], 0
je short loc_5027aa
mov eax, dword ptr [esi + 020030h]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 010h]
mov eax, dword ptr [esi + 020030h]
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_5027aa:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN19CAEStreamingDecoderD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
