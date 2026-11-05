.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESmoothFadeThread:byte
extern _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb:near
public _ZN19CAEStreamingChannel4StopEb
public loc_4f1ab7
public loc_4f1ad3
.text segment byte public use32 'CODE'
_ZN19CAEStreamingChannel4StopEb:
push esi
push 1
mov esi, ecx
mov eax, dword ptr [esi + 8]
push 023h
push 0C2C80000h
push eax
mov ecx, offset AESmoothFadeThread
call near ptr _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb
test al, al
jne short loc_4f1ab7
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 048h]
loc_4f1ab7:
mov al, byte ptr [esp + 8]
test al, al
je short loc_4f1ad3
mov dword ptr [esi + 060074h], 0FFFFFFFBh
mov dword ptr [esi + 060084h], 0
loc_4f1ad3:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
