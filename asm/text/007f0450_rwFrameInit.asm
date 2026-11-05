.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _rwFrameInternalInit:near
public __rwFrameInit
.text segment byte public use32 'CODE'
__rwFrameInit:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _rwFrameInternalInit
mov al, byte ptr [esi + 3]
add esp, 4
or al, 010h
mov byte ptr [esi + 3], al
mov eax, 1
pop esi
ret
db 090h,090h,090h
.text ends
end
