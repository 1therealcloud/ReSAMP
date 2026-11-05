.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __close:near
extern __flush:near
extern __freebuf:near
extern _free:near
public __fclose_lk
public loc_823170
public loc_823182
.text segment byte public use32 'CODE'
__fclose_lk:
push esi
mov esi, dword ptr [esp + 8]
push edi
or edi, 0FFFFFFFFh
test byte ptr [esi + 0Ch], 083h
je short loc_823182
push esi
call near ptr __flush
push esi
mov edi, eax
call near ptr __freebuf
push dword ptr [esi + 010h]
call near ptr __close
add esp, 0Ch
test eax, eax
jge short loc_823170
or edi, 0FFFFFFFFh
jmp short loc_823182
loc_823170:
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je short loc_823182
push eax
call near ptr _free
and dword ptr [esi + 01Ch], 0
pop ecx
loc_823182:
and dword ptr [esi + 0Ch], 0
mov eax, edi
pop edi
pop esi
ret
.text ends
end
