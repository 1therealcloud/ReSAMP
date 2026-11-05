.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _strcat:near
public __strcats
public loc_825320
public loc_825334
.text segment byte public use32 'CODE'
__strcats:
push edi
mov edi, dword ptr [esp + 0Ch]
test edi, edi
jle short loc_825334
push esi
lea esi, [esp + 010h]
loc_825320:
add esi, 4
push dword ptr [esi]
push dword ptr [esp + 010h]
call near ptr _strcat
dec edi
pop ecx
pop ecx
jne short loc_825320
pop esi
loc_825334:
pop edi
ret
.text ends
end
