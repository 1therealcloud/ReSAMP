.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0exception@@QAE@ABV0@@Z:near
extern sub_822e2f:near
public ??4exception@@QAEAAV0@ABV0@@Z
public loc_822f3a
.text segment byte public use32 'CODE'
??4exception@@QAEAAV0@ABV0@@Z:
push esi
mov esi, ecx
cmp esi, dword ptr [esp + 8]
je short loc_822f3a
call near ptr sub_822e2f
push dword ptr [esp + 8]
mov ecx, esi
call near ptr ??0exception@@QAE@ABV0@@Z
loc_822f3a:
mov eax, esi
pop esi
ret 4
.text ends
end
