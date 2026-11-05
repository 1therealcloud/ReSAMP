.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
public sub_8216ff
.text segment byte public use32 'CODE'
sub_8216ff:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
mov dword ptr [esi], eax
call near ptr __getptd
mov eax, dword ptr [eax + 084h]
mov dword ptr [esi + 4], eax
call near ptr __getptd
mov dword ptr [eax + 084h], esi
mov eax, esi
pop esi
ret
.text ends
end
