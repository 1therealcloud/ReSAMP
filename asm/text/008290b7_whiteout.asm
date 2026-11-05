.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __inc:near
extern _isspace:near
public __whiteout
public loc_8290b8
.text segment byte public use32 'CODE'
__whiteout:
push edi
loc_8290b8:
mov edx, dword ptr [esp + 8]
inc dword ptr [esi]
call near ptr __inc
mov edi, eax
push edi
call near ptr _isspace
test eax, eax
pop ecx
jne short loc_8290b8
mov eax, edi
pop edi
ret
.text ends
end
