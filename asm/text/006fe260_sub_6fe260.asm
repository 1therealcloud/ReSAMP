.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6fe260
public loc_6fe276
public loc_6fe287
public loc_6fe29b
public loc_6fe2af
public loc_6fe2c3
public loc_6fe2da
public loc_6fe2ee
public loc_6fe305
public loc_6fe31c
public loc_6fe330
public loc_6fe347
public loc_6fe35e
public loc_6fe372
public loc_6fe386
public loc_6fe39d
public loc_6fe3b4
public loc_6fe3cb
public loc_6fe3df
public loc_6fe3f6
public loc_6fe40d
public loc_6fe424
public loc_6fe438
public loc_6fe44f
public loc_6fe466
public loc_6fe47d
public loc_6fe491
public loc_6fe4a8
public loc_6fe4bf
public loc_6fe4d6
public loc_6fe4ea
public loc_6fe501
public loc_6fe518
public loc_6fe52f
public loc_6fe543
public loc_6fe55a
public loc_6fe571
public loc_6fe588
public loc_6fe59c
public loc_6fe5b3
public loc_6fe5ca
public loc_6fe5e1
public loc_6fe5f5
public loc_6fe60c
public loc_6fe623
public loc_6fe63a
public loc_6fe64e
public loc_6fe665
public loc_6fe67c
public loc_6fe690
public loc_6fe6a7
public loc_6fe6be
public loc_6fe6d5
public loc_6fe6e9
public loc_6fe700
public loc_6fe717
public loc_6fe72e
public loc_6fe742
public loc_6fe759
public loc_6fe770
public loc_6fe787
public loc_6fe79b
public loc_6fe7b2
public loc_6fe7c9
public loc_6fe7e0
public loc_6fe7f4
public loc_6fe80b
public loc_6fe822
public loc_6fe839
public loc_6fe84d
public loc_6fe864
public loc_6fe87b
public loc_6fe892
public loc_6fe8a6
public loc_6fe8bd
public loc_6fe8d4
public loc_6fe8eb
public loc_6fe902
public loc_6fe916
public loc_6fe92d
public loc_6fe944
public loc_6fe95b
public loc_6fe96f
public loc_6fe986
public loc_6fe99d
public loc_6fe9b4
public loc_6fe9c8
public loc_6fe9df
public loc_6fe9f4
.text segment byte public use32 'CODE'
sub_6fe260:
movzx eax, al
add eax, -021h
cmp eax, 05Dh
db 0Fh,087h,070h,07h,00h,00h ; ja 0x6fe9df
db 0FFh,024h,085h,0F4h,0E9h,06Fh,00h ; jmp dword ptr [eax*4 + 0x6fe9f4]
loc_6fe276:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
xor ecx, ecx
mov dword ptr [eax], ecx
ret
loc_6fe287:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
xor ecx, ecx
mov dword ptr [eax], ecx
ret
loc_6fe29b:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 1
mov dword ptr [eax], ecx
ret
loc_6fe2af:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov ecx, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], ecx
ret
loc_6fe2c3:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 1
mov dword ptr [eax], ecx
ret
loc_6fe2da:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 2
mov dword ptr [eax], ecx
ret
loc_6fe2ee:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 2
mov dword ptr [eax], ecx
ret
loc_6fe305:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 2
mov dword ptr [eax], ecx
ret
loc_6fe31c:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 3
mov dword ptr [eax], ecx
ret
loc_6fe330:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 3
mov dword ptr [eax], ecx
ret
loc_6fe347:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 3
mov dword ptr [eax], ecx
ret
loc_6fe35e:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov ecx, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], ecx
ret
loc_6fe372:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 4
mov dword ptr [eax], ecx
ret
loc_6fe386:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 4
mov dword ptr [eax], ecx
ret
loc_6fe39d:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 4
mov dword ptr [eax], ecx
ret
loc_6fe3b4:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 4
mov dword ptr [eax], ecx
ret
loc_6fe3cb:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 5
mov dword ptr [eax], ecx
ret
loc_6fe3df:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 5
mov dword ptr [eax], ecx
ret
loc_6fe3f6:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 5
mov dword ptr [eax], ecx
ret
loc_6fe40d:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 5
mov dword ptr [eax], ecx
ret
loc_6fe424:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 6
mov dword ptr [eax], ecx
ret
loc_6fe438:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 6
mov dword ptr [eax], ecx
ret
loc_6fe44f:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 6
mov dword ptr [eax], ecx
ret
loc_6fe466:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 6
mov dword ptr [eax], ecx
ret
loc_6fe47d:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 7
mov dword ptr [eax], ecx
ret
loc_6fe491:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 7
mov dword ptr [eax], ecx
ret
loc_6fe4a8:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 7
mov dword ptr [eax], ecx
ret
loc_6fe4bf:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 7
mov dword ptr [eax], ecx
ret
loc_6fe4d6:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 8
mov dword ptr [eax], ecx
ret
loc_6fe4ea:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 8
mov dword ptr [eax], ecx
ret
loc_6fe501:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 8
mov dword ptr [eax], ecx
ret
loc_6fe518:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 8
mov dword ptr [eax], ecx
ret
loc_6fe52f:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 9
mov dword ptr [eax], ecx
ret
loc_6fe543:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 9
mov dword ptr [eax], ecx
ret
loc_6fe55a:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 9
mov dword ptr [eax], ecx
ret
loc_6fe571:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 9
mov dword ptr [eax], ecx
ret
loc_6fe588:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Ah
mov dword ptr [eax], ecx
ret
loc_6fe59c:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Ah
mov dword ptr [eax], ecx
ret
loc_6fe5b3:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Ah
mov dword ptr [eax], ecx
ret
loc_6fe5ca:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Ah
mov dword ptr [eax], ecx
ret
loc_6fe5e1:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Bh
mov dword ptr [eax], ecx
ret
loc_6fe5f5:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Bh
mov dword ptr [eax], ecx
ret
loc_6fe60c:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Bh
mov dword ptr [eax], ecx
ret
loc_6fe623:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Bh
mov dword ptr [eax], ecx
ret
loc_6fe63a:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Ch
mov dword ptr [eax], ecx
ret
loc_6fe64e:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Ch
mov dword ptr [eax], ecx
ret
loc_6fe665:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Ch
mov dword ptr [eax], ecx
ret
loc_6fe67c:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Dh
mov dword ptr [eax], ecx
ret
loc_6fe690:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Dh
mov dword ptr [eax], ecx
ret
loc_6fe6a7:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Dh
mov dword ptr [eax], ecx
ret
loc_6fe6be:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Dh
mov dword ptr [eax], ecx
ret
loc_6fe6d5:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Eh
mov dword ptr [eax], ecx
ret
loc_6fe6e9:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Eh
mov dword ptr [eax], ecx
ret
loc_6fe700:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Eh
mov dword ptr [eax], ecx
ret
loc_6fe717:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Eh
mov dword ptr [eax], ecx
ret
loc_6fe72e:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Fh
mov dword ptr [eax], ecx
ret
loc_6fe742:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Fh
mov dword ptr [eax], ecx
ret
loc_6fe759:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Fh
mov dword ptr [eax], ecx
ret
loc_6fe770:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 0Fh
mov dword ptr [eax], ecx
ret
loc_6fe787:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 010h
mov dword ptr [eax], ecx
ret
loc_6fe79b:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 010h
mov dword ptr [eax], ecx
ret
loc_6fe7b2:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 010h
mov dword ptr [eax], ecx
ret
loc_6fe7c9:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 010h
mov dword ptr [eax], ecx
ret
loc_6fe7e0:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 011h
mov dword ptr [eax], ecx
ret
loc_6fe7f4:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 011h
mov dword ptr [eax], ecx
ret
loc_6fe80b:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 011h
mov dword ptr [eax], ecx
ret
loc_6fe822:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 011h
mov dword ptr [eax], ecx
ret
loc_6fe839:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 012h
mov dword ptr [eax], ecx
ret
loc_6fe84d:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 012h
mov dword ptr [eax], ecx
ret
loc_6fe864:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 012h
mov dword ptr [eax], ecx
ret
loc_6fe87b:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 012h
mov dword ptr [eax], ecx
ret
loc_6fe892:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 013h
mov dword ptr [eax], ecx
ret
loc_6fe8a6:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 013h
mov dword ptr [eax], ecx
ret
loc_6fe8bd:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 013h
mov dword ptr [eax], ecx
ret
loc_6fe8d4:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 014h
mov dword ptr [eax], ecx
ret
loc_6fe8eb:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 014h
mov dword ptr [eax], ecx
ret
loc_6fe902:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 015h
mov dword ptr [eax], ecx
ret
loc_6fe916:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 015h
mov dword ptr [eax], ecx
ret
loc_6fe92d:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 015h
mov dword ptr [eax], ecx
ret
loc_6fe944:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 015h
mov dword ptr [eax], ecx
ret
loc_6fe95b:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 016h
mov dword ptr [eax], ecx
ret
loc_6fe96f:
mov edx, dword ptr [esp + 4]
mov eax, 1
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 016h
mov dword ptr [eax], ecx
ret
loc_6fe986:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 016h
mov dword ptr [eax], ecx
ret
loc_6fe99d:
mov edx, dword ptr [esp + 4]
mov eax, 3
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 016h
mov dword ptr [eax], ecx
ret
loc_6fe9b4:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 017h
mov dword ptr [eax], ecx
ret
loc_6fe9c8:
mov edx, dword ptr [esp + 4]
mov eax, 2
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 017h
mov dword ptr [eax], ecx
ret
loc_6fe9df:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov ecx, 01Ah
mov dword ptr [eax], ecx
ret
db 090h
loc_6fe9f4:
dd offset loc_6fe276
db 0DFh,0E9h,06Fh,00h,044h,0E9h,06Fh,00h,05Bh,0E9h,06Fh,00h,02Dh,0E9h,06Fh,00h
db 087h,0E2h,06Fh,00h,0DFh,0E9h,06Fh,00h,09Bh,0E2h,06Fh,00h,0AFh,0E2h,06Fh,00h
db 06Fh,0E9h,06Fh,00h,0C3h,0E2h,06Fh,00h,0DFh,0E9h,06Fh,00h,0DAh,0E2h,06Fh,00h
db 0EEh,0E2h,06Fh,00h,0DFh,0E9h,06Fh,00h,05h,0E3h,06Fh,00h,01Ch,0E3h,06Fh,00h
db 030h,0E3h,06Fh,00h,047h,0E3h,06Fh,00h,05Eh,0E3h,06Fh,00h,072h,0E3h,06Fh,00h
db 086h,0E3h,06Fh,00h,09Dh,0E3h,06Fh,00h,0B4h,0E3h,06Fh,00h,0CBh,0E3h,06Fh,00h
db 0F6h,0E3h,06Fh,00h,0DFh,0E3h,06Fh,00h,0D4h,0E8h,06Fh,00h,0DFh,0E9h,06Fh,00h
db 0EBh,0E8h,06Fh,00h,0Dh,0E4h,06Fh,00h,086h,0E9h,06Fh,00h,024h,0E4h,06Fh,00h
db 038h,0E4h,06Fh,00h,04Fh,0E4h,06Fh,00h,066h,0E4h,06Fh,00h,07Dh,0E4h,06Fh,00h
db 091h,0E4h,06Fh,00h,0A8h,0E4h,06Fh,00h,0BFh,0E4h,06Fh,00h,0D6h,0E4h,06Fh,00h
db 0EAh,0E4h,06Fh,00h,01h,0E5h,06Fh,00h,018h,0E5h,06Fh,00h,02Fh,0E5h,06Fh,00h
db 043h,0E5h,06Fh,00h,05Ah,0E5h,06Fh,00h,071h,0E5h,06Fh,00h,088h,0E5h,06Fh,00h
db 09Ch,0E5h,06Fh,00h,0B3h,0E5h,06Fh,00h,0CAh,0E5h,06Fh,00h,0E1h,0E5h,06Fh,00h
db 0F5h,0E5h,06Fh,00h,0Ch,0E6h,06Fh,00h,023h,0E6h,06Fh,00h,03Ah,0E6h,06Fh,00h
db 04Eh,0E6h,06Fh,00h,065h,0E6h,06Fh,00h,0DFh,0E9h,06Fh,00h,07Ch,0E6h,06Fh,00h
db 02h,0E9h,06Fh,00h,0DFh,0E9h,06Fh,00h,0DFh,0E9h,06Fh,00h,090h,0E6h,06Fh,00h
db 0A7h,0E6h,06Fh,00h,0BEh,0E6h,06Fh,00h,0D5h,0E6h,06Fh,00h,0E9h,0E6h,06Fh,00h
db 00h,0E7h,06Fh,00h,017h,0E7h,06Fh,00h,02Eh,0E7h,06Fh,00h,042h,0E7h,06Fh,00h
db 059h,0E7h,06Fh,00h,070h,0E7h,06Fh,00h,087h,0E7h,06Fh,00h,09Bh,0E7h,06Fh,00h
db 0B2h,0E7h,06Fh,00h,0C9h,0E7h,06Fh,00h,0E0h,0E7h,06Fh,00h,0F4h,0E7h,06Fh,00h
db 0Bh,0E8h,06Fh,00h,022h,0E8h,06Fh,00h,039h,0E8h,06Fh,00h,04Dh,0E8h,06Fh,00h
db 064h,0E8h,06Fh,00h,07Bh,0E8h,06Fh,00h,092h,0E8h,06Fh,00h,0A6h,0E8h,06Fh,00h
db 0BDh,0E8h,06Fh,00h,0B4h,0E9h,06Fh,00h,09Dh,0E9h,06Fh,00h,0C8h,0E9h,06Fh,00h
db 016h,0E9h,06Fh,00h,090h,090h,090h,090h
.text ends
end
