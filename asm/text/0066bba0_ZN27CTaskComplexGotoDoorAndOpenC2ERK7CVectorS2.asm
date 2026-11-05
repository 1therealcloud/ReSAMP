.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZTV27CTaskComplexGotoDoorAndOpen:byte
public _ZN27CTaskComplexGotoDoorAndOpenC2ERK7CVectorS2_
.text segment byte public use32 'CODE'
_ZN27CTaskComplexGotoDoorAndOpenC2ERK7CVectorS2_:
push esi
push edi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esi], offset _ZTV27CTaskComplexGotoDoorAndOpen
xor eax, eax
mov dword ptr [esi + 0Ch], eax
mov edi, dword ptr [edx]
lea ecx, [esi + 010h]
mov dword ptr [ecx], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 010h]
mov edi, dword ptr [edx]
lea ecx, [esi + 01Ch]
mov dword ptr [ecx], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 030h], al
mov byte ptr [esi + 031h], al
and byte ptr [esi + 034h], 0F4h
pop edi
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
