.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN9CColStore13LoadCollisionE7CVectorb:near
extern _ZN9CIplStore8LoadIplsE7CVectorb:near
public _ZN10CStreaming18LoadSceneCollisionERK7CVector
.text segment byte public use32 'CODE'
_ZN10CStreaming18LoadSceneCollisionERK7CVector:
push esi
mov esi, dword ptr [esp + 8]
push 1
sub esp, 0Ch
mov eax, esi
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr _ZN9CColStore13LoadCollisionE7CVectorb
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
add esp, 010h
push 1
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esi + 8]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
call near ptr _ZN9CIplStore8LoadIplsE7CVectorb
add esp, 010h
pop esi
mov dword ptr [esp + 4], 0
jmp near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
