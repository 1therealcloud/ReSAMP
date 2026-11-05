.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strcasecmp:near
public _ZN17CScriptsForBrains33GetIndexOfScriptBrainWithThisNameEPKca
public loc_46aa40
public loc_46aa62
public loc_46aa74
.text segment byte public use32 'CODE'
_ZN17CScriptsForBrains33GetIndexOfScriptBrainWithThisNameEPKca:
push ebx
mov bl, byte ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov edi, ecx
xor esi, esi
loc_46aa40:
movzx eax, si
lea eax, [eax + eax*4]
mov cl, byte ptr [edi + eax*4 + 2]
cmp cl, bl
lea eax, [edi + eax*4]
jne short loc_46aa62
add eax, 0Ch
push ebp
push eax
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_46aa74
loc_46aa62:
inc esi
cmp si, 046h
jb short loc_46aa40
pop edi
pop esi
pop ebp
or ax, 0FFFFh
pop ebx
ret 8
loc_46aa74:
pop edi
mov ax, si
pop esi
pop ebp
pop ebx
ret 8
db 090h,090h
.text ends
end
