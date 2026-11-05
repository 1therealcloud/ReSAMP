.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6fd7c0
public loc_6fd7dd
public loc_6fd7ee
public loc_6fd802
public loc_6fd816
public loc_6fd82a
public loc_6fd83e
public loc_6fd852
public loc_6fd869
public loc_6fd880
public loc_6fd894
public loc_6fd8ab
public loc_6fd8bf
public loc_6fd8d6
public loc_6fd8ea
public loc_6fd901
public loc_6fd918
public loc_6fd92c
public loc_6fd940
public loc_6fd957
public loc_6fd96e
public loc_6fd985
public loc_6fd999
public loc_6fd9b0
public loc_6fd9c7
public loc_6fd9de
public loc_6fd9f2
public loc_6fda09
public loc_6fda20
public loc_6fda37
public loc_6fda4b
public loc_6fda62
public loc_6fda79
public loc_6fda90
public loc_6fdaa4
public loc_6fdabb
public loc_6fdad2
public loc_6fdae9
public loc_6fdb00
public loc_6fdb98
.text segment byte public use32 'CODE'
sub_6fd7c0:
movzx eax, al
add eax, -020h
cmp eax, 05Ah
db 0Fh,087h,01Ah,03h,00h,00h ; ja 0x6fdae9
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6fdb98]
dd offset loc_6fdb98
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6fdb00]
dd offset loc_6fdb00
loc_6fd7dd:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
xor ecx, ecx
mov dword ptr [eax], ecx
ret
loc_6fd7ee:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
xor ecx, ecx
mov dword ptr [eax], ecx
ret
loc_6fd802:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
xor ecx, ecx
mov dword ptr [eax], ecx
ret
loc_6fd816:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
xor ecx, ecx
mov dword ptr [eax], ecx
ret
loc_6fd82a:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 1
mov dword ptr [eax], ecx
ret
loc_6fd83e:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov ecx, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], ecx
ret
loc_6fd852:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 1
mov dword ptr [eax], ecx
ret
loc_6fd869:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 1
mov dword ptr [eax], ecx
ret
loc_6fd880:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 2
mov dword ptr [eax], ecx
ret
loc_6fd894:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 2
mov dword ptr [eax], ecx
ret
loc_6fd8ab:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov ecx, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], ecx
ret
loc_6fd8bf:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 2
mov dword ptr [eax], ecx
ret
loc_6fd8d6:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 3
mov dword ptr [eax], ecx
ret
loc_6fd8ea:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 3
mov dword ptr [eax], ecx
ret
loc_6fd901:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 3
mov dword ptr [eax], ecx
ret
loc_6fd918:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov ecx, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], ecx
ret
loc_6fd92c:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 4
mov dword ptr [eax], ecx
ret
loc_6fd940:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 4
mov dword ptr [eax], ecx
ret
loc_6fd957:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 4
mov dword ptr [eax], ecx
ret
loc_6fd96e:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 4
mov dword ptr [eax], ecx
ret
loc_6fd985:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 5
mov dword ptr [eax], ecx
ret
loc_6fd999:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 5
mov dword ptr [eax], ecx
ret
loc_6fd9b0:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 5
mov dword ptr [eax], ecx
ret
loc_6fd9c7:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 5
mov dword ptr [eax], ecx
ret
loc_6fd9de:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 6
mov dword ptr [eax], ecx
ret
loc_6fd9f2:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 6
mov dword ptr [eax], ecx
ret
loc_6fda09:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 6
mov dword ptr [eax], ecx
ret
loc_6fda20:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 6
mov dword ptr [eax], ecx
ret
loc_6fda37:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 7
mov dword ptr [eax], ecx
ret
loc_6fda4b:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 7
mov dword ptr [eax], ecx
ret
loc_6fda62:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 7
mov dword ptr [eax], ecx
ret
loc_6fda79:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 7
mov dword ptr [eax], ecx
ret
loc_6fda90:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 8
mov dword ptr [eax], ecx
ret
loc_6fdaa4:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 8
mov dword ptr [eax], ecx
ret
loc_6fdabb:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 8
mov dword ptr [eax], ecx
ret
loc_6fdad2:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 8
mov dword ptr [eax], ecx
ret
loc_6fdae9:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 9
mov dword ptr [eax], ecx
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6fdb00:
dd offset loc_6fdae9
dd offset loc_6fda09
dd offset loc_6fda20
dd offset loc_6fda37
dd offset loc_6fda4b
dd offset loc_6fda62
dd offset loc_6fda79
dd offset loc_6fda90
dd offset loc_6fdaa4
dd offset loc_6fdabb
dd offset loc_6fdad2
dd offset loc_6fd7dd
dd offset loc_6fd7ee
dd offset loc_6fd802
dd offset loc_6fd816
dd offset loc_6fd82a
dd offset loc_6fd83e
dd offset loc_6fd852
dd offset loc_6fd869
dd offset loc_6fd880
dd offset loc_6fd894
dd offset loc_6fd8ab
dd offset loc_6fd8bf
dd offset loc_6fd8d6
dd offset loc_6fd8ea
dd offset loc_6fd901
dd offset loc_6fd918
dd offset loc_6fd92c
dd offset loc_6fd940
dd offset loc_6fd957
dd offset loc_6fd96e
dd offset loc_6fd985
dd offset loc_6fd999
dd offset loc_6fd9b0
dd offset loc_6fd9c7
dd offset loc_6fd9de
dd offset loc_6fd9f2
dd offset loc_6fdae9
loc_6fdb98:
db 00h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h
db 01h,02h,03h,04h,05h,06h,07h,08h,09h,0Ah,025h,025h,025h,025h,025h,025h
db 025h,0Bh,0Ch,0Dh,0Eh,0Fh,010h,011h,012h,013h,014h,015h,016h,017h,018h,019h
db 01Ah,01Bh,01Ch,01Dh,01Eh,01Fh,020h,021h,022h,023h,024h,025h,025h,025h,025h,025h
db 025h,0Bh,0Ch,0Dh,0Eh,0Fh,010h,011h,012h,013h,014h,015h,016h,017h,018h,019h
db 01Ah,01Bh,01Ch,01Dh,01Eh,01Fh,020h,021h,022h,023h,024h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
