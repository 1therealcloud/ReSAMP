.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern UVAnimOffset:byte
public _UVAnimConstructor
.text segment byte public use32 'CODE'
_UVAnimConstructor:
mov edx, dword ptr [esp + 4]
push esi
mov esi, dword ptr ds:[UVAnimOffset]
push edi
mov ecx, 0Ah
xor eax, eax
lea edi, [esi + edx*1]
rep stosd
pop edi
mov eax, edx
pop esi
ret
db 090h,090h,090h
.text ends
end
