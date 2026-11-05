.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __allmul
public loc_82ab99
.text segment byte public use32 'CODE'
__allmul:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 010h]
or ecx, eax
mov ecx, dword ptr [esp + 0Ch]
jne short loc_82ab99
mov eax, dword ptr [esp + 4]
mul ecx
ret 010h
loc_82ab99:
push ebx
mul ecx
mov ebx, eax
mov eax, dword ptr [esp + 8]
mul dword ptr [esp + 014h]
add ebx, eax
mov eax, dword ptr [esp + 8]
mul ecx
add edx, ebx
pop ebx
ret 010h
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
