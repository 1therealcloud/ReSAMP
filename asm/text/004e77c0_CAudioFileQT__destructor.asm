.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CAEStreamingDecoderD2Ev:near
extern _ZdlPv:near
extern _eh_handler_4e77c0:near
extern _vmt_CAudioFileQT:byte
extern sub_818450:near
extern sub_819270:near
extern sub_819b20:near
public _CAudioFileQT__destructor
public loc_4e77fb
public loc_4e7823
.text segment byte public use32 'CODE'
_CAudioFileQT__destructor:
push -1
push offset _eh_handler_4e77c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _vmt_CAudioFileQT
mov eax, dword ptr [esi + 8]
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4e77fb
push eax
call near ptr _ZdlPv
add esp, 4
loc_4e77fb:
mov al, byte ptr [esi + 0Ch]
test al, al
je short loc_4e7823
mov eax, dword ptr [esi + 010h]
push eax
call near ptr sub_819b20
mov ecx, dword ptr [esi + 098h]
push ecx
call near ptr sub_819270
mov edx, dword ptr [esi + 018h]
push edx
call near ptr sub_818450
add esp, 0Ch
loc_4e7823:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN19CAEStreamingDecoderD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
