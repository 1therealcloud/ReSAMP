.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CBoundingBoxC2Ev:near
public _ZN9CColModelC2Ev
.text segment byte public use32 'CODE'
_ZN9CColModelC2Ev:
push esi
mov esi, ecx
call near ptr _ZN12CBoundingBoxC2Ev
xor eax, eax
mov byte ptr [esi + 028h], al
mov dword ptr [esi + 02Ch], eax
mov al, byte ptr [esi + 029h]
and al, 0FCh
or al, 4
mov byte ptr [esi + 029h], al
mov eax, esi
pop esi
ret
db 090h,090h
.text ends
end
