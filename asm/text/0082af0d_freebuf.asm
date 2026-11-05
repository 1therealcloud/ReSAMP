.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _free:near
public __freebuf
public loc_82af36
.text segment byte public use32 'CODE'
__freebuf:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 0Ch]
test al, 083h
je short loc_82af36
test al, 8
je short loc_82af36
push dword ptr [esi + 8]
call near ptr _free
and word ptr [esi + 0Ch], 0FBF7h
xor eax, eax
pop ecx
mov dword ptr [esi], eax
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 4], eax
loc_82af36:
pop esi
ret
.text ends
end
