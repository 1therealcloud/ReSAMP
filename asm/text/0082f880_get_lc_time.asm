.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_835996:near
extern unk_c9af6a:byte
extern unk_c9af6c:byte
public __get_lc_time
public loc_82f8a2
.text segment byte public use32 'CODE'
__get_lc_time:
push ebp
mov ebp, esp
push ecx
push ecx
test esi, esi
movzx eax, word ptr ds:[unk_c9af6a]
movzx ecx, word ptr ds:[unk_c9af6c]
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp - 8], ecx
jne short loc_82f8a2
or eax, 0FFFFFFFFh
leave
ret
loc_82f8a2:
push ebx
push edi
lea ecx, [esi + 4]
push ecx
push 031h
xor ebx, ebx
push eax
inc ebx
push ebx
call near ptr sub_835996
mov edi, eax
lea eax, [esi + 8]
push eax
push 032h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 0Ch]
push eax
push 033h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 010h]
push eax
push 034h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
add esp, 040h
or edi, eax
lea eax, [esi + 014h]
push eax
push 035h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 018h]
push eax
push 036h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
push esi
push 037h
push dword ptr [ebp - 4]
or edi, eax
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 020h]
push eax
push 02Ah
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
add esp, 040h
or edi, eax
lea eax, [esi + 024h]
push eax
push 02Bh
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 028h]
push eax
push 02Ch
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 02Ch]
push eax
push 02Dh
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 030h]
push eax
push 02Eh
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
add esp, 040h
or edi, eax
lea eax, [esi + 034h]
push eax
push 02Fh
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 01Ch]
push eax
push 030h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 038h]
push eax
push 044h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 03Ch]
push eax
push 045h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
add esp, 040h
or edi, eax
lea eax, [esi + 040h]
push eax
push 046h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 044h]
push eax
push 047h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 048h]
push eax
push 048h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 04Ch]
push eax
push 049h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
add esp, 040h
or edi, eax
lea eax, [esi + 050h]
push eax
push 04Ah
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 054h]
push eax
push 04Bh
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 058h]
push eax
push 04Ch
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 05Ch]
push eax
push 04Dh
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
add esp, 040h
or edi, eax
lea eax, [esi + 060h]
push eax
push 04Eh
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 064h]
push eax
push 04Fh
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 068h]
push eax
push 038h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 06Ch]
push eax
push 039h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
add esp, 040h
or edi, eax
lea eax, [esi + 070h]
push eax
push 03Ah
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 074h]
push eax
push 03Bh
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 078h]
push eax
push 03Ch
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 07Ch]
push eax
push 03Dh
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
add esp, 040h
or edi, eax
lea eax, [esi + 080h]
push eax
push 03Eh
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 084h]
push eax
push 03Fh
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 088h]
push eax
push 040h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 08Ch]
push eax
push 041h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
add esp, 040h
or edi, eax
lea eax, [esi + 090h]
push eax
push 042h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 094h]
push eax
push 043h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 098h]
push eax
push 028h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 09Ch]
push eax
push 029h
push dword ptr [ebp - 4]
push ebx
call near ptr sub_835996
add esp, 040h
or edi, eax
lea eax, [esi + 0A0h]
push eax
push 01Fh
push dword ptr [ebp - 8]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 0A4h]
push eax
push 020h
push dword ptr [ebp - 8]
push ebx
call near ptr sub_835996
or edi, eax
lea eax, [esi + 0A8h]
push eax
push 01003h
push dword ptr [ebp - 8]
push ebx
call near ptr sub_835996
mov ebx, dword ptr [ebp - 8]
or edi, eax
lea eax, [esi + 0B0h]
push eax
push 01009h
push ebx
push 0
call near ptr sub_835996
add esp, 040h
or edi, eax
mov dword ptr [esi + 0ACh], ebx
mov eax, edi
pop edi
pop ebx
leave
ret
.text ends
end
