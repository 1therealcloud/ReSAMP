.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __FillZeroMan
.text segment byte public use32 'CODE'
__FillZeroMan:
push edi
mov edi, dword ptr [esp + 8]
xor eax, eax
stosd
stosd
stosd
pop edi
ret
.text ends
end
