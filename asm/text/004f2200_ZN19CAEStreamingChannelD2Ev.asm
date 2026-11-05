.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESmoothFadeThread:byte
extern _ZN15CAEAudioChannelD2Ev:near
extern _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb:near
extern _ZTV19CAEStreamingChannel:byte
extern _eh_handler_4f2200:near
public _ZN19CAEStreamingChannelD2Ev
public loc_4f224e
public loc_4f226e
public loc_4f227e
public loc_4f2291
public loc_4f22ab
public loc_4f22c2
.text segment byte public use32 'CODE'
_ZN19CAEStreamingChannelD2Ev:
push -1
push offset _eh_handler_4f2200
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset _ZTV19CAEStreamingChannel
mov eax, dword ptr [esi + 8]
push 1
push 023h
push 0C2C80000h
xor edi, edi
push eax
mov ecx, offset AESmoothFadeThread
mov dword ptr [esp + 024h], edi
call near ptr _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb
test al, al
jne short loc_4f224e
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 048h]
loc_4f224e:
mov eax, dword ptr [esi + 8]
cmp eax, edi
mov dword ptr [esi + 060074h], 0FFFFFFFBh
mov dword ptr [esi + 060084h], edi
je short loc_4f226e
mov edx, dword ptr [eax]
push edi
push edi
push edi
push eax
call dword ptr [edx + 054h]
loc_4f226e:
mov eax, dword ptr [esi + 060090h]
cmp eax, edi
je short loc_4f227e
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_4f227e:
mov eax, dword ptr [esi + 8]
cmp eax, edi
mov dword ptr [esi + 060090h], edi
je short loc_4f2291
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_4f2291:
mov ecx, dword ptr [esi + 06006Ch]
cmp ecx, edi
mov dword ptr [esi + 8], edi
je short loc_4f22ab
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax + 018h]
mov dword ptr [esi + 06006Ch], edi
loc_4f22ab:
mov ecx, dword ptr [esi + 060070h]
cmp ecx, edi
je short loc_4f22c2
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx + 018h]
mov dword ptr [esi + 060070h], edi
loc_4f22c2:
mov ecx, esi
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr _ZN15CAEAudioChannelD2Ev
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
