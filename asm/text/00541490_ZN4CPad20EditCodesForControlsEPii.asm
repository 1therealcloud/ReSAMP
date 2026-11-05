.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad11NewKeyStateE:byte
extern _ZN4CPad11OldKeyStateE:byte
extern unk_b72f22:byte
extern unk_b72f24:byte
extern unk_b72f26:byte
extern unk_b72f28:byte
extern unk_b72f2a:byte
extern unk_b72f38:byte
extern unk_b72f3a:byte
extern unk_b72f3c:byte
extern unk_b72f3e:byte
extern unk_b72f40:byte
extern unk_b73138:byte
extern unk_b7313a:byte
extern unk_b7313c:byte
extern unk_b7313e:byte
extern unk_b73140:byte
extern unk_b73142:byte
extern unk_b73144:byte
extern unk_b73146:byte
extern unk_b73148:byte
extern unk_b7314a:byte
extern unk_b7314c:byte
extern unk_b7314e:byte
extern unk_b73150:byte
extern unk_b73152:byte
extern unk_b73154:byte
extern unk_b73156:byte
extern unk_b73158:byte
extern unk_b7315a:byte
extern unk_b7315c:byte
extern unk_b7315e:byte
extern unk_b73160:byte
extern unk_b73162:byte
extern unk_b73164:byte
extern unk_b73166:byte
extern unk_b73168:byte
extern unk_b7316a:byte
extern unk_b7316c:byte
extern unk_b7316e:byte
extern unk_b73170:byte
extern unk_b73172:byte
extern unk_b73174:byte
extern unk_b73176:byte
extern unk_b73178:byte
extern unk_b7317a:byte
extern unk_b7317c:byte
extern unk_b7317e:byte
extern unk_b73180:byte
extern unk_b73182:byte
extern unk_b73184:byte
extern unk_b73186:byte
extern unk_b73188:byte
extern unk_b7318a:byte
extern unk_b7318c:byte
extern unk_b7318e:byte
extern unk_b73192:byte
extern unk_b73194:byte
extern unk_b73196:byte
extern unk_b73198:byte
extern unk_b7319a:byte
extern unk_b731a8:byte
extern unk_b731aa:byte
extern unk_b731ac:byte
extern unk_b731ae:byte
extern unk_b731b0:byte
extern unk_b733a8:byte
extern unk_b733aa:byte
extern unk_b733ac:byte
extern unk_b733ae:byte
extern unk_b733b0:byte
extern unk_b733b2:byte
extern unk_b733b4:byte
extern unk_b733b6:byte
extern unk_b733b8:byte
extern unk_b733ba:byte
extern unk_b733bc:byte
extern unk_b733be:byte
extern unk_b733c0:byte
extern unk_b733c2:byte
extern unk_b733c4:byte
extern unk_b733c6:byte
extern unk_b733c8:byte
extern unk_b733ca:byte
extern unk_b733cc:byte
extern unk_b733ce:byte
extern unk_b733d0:byte
extern unk_b733d2:byte
extern unk_b733d4:byte
extern unk_b733d6:byte
extern unk_b733d8:byte
extern unk_b733da:byte
extern unk_b733dc:byte
extern unk_b733de:byte
extern unk_b733e0:byte
extern unk_b733e2:byte
extern unk_b733e4:byte
extern unk_b733e6:byte
extern unk_b733e8:byte
extern unk_b733ea:byte
extern unk_b733ec:byte
extern unk_b733ee:byte
extern unk_b733f0:byte
extern unk_b733f2:byte
extern unk_b733f4:byte
extern unk_b733f6:byte
extern unk_b733f8:byte
extern unk_b733fa:byte
extern unk_b733fc:byte
extern unk_b733fe:byte
public _ZN4CPad20EditCodesForControlsEPii
public loc_5414a3
public loc_5414bc
public loc_5414d5
public loc_5414eb
public loc_541504
public loc_54151d
public loc_541540
public loc_541559
public loc_54156f
public loc_541588
public loc_5415a1
public loc_5415ba
public loc_5415d3
public loc_5415fc
public loc_541616
public loc_541630
public loc_54164a
public loc_541664
public loc_54167e
public loc_541698
public loc_5416b2
public loc_5416cc
public loc_5416e6
public loc_541700
public loc_54171a
public loc_541734
public loc_54174e
public loc_541768
public loc_541782
public loc_54179c
public loc_5417b6
public loc_5417d0
public loc_5417ea
public loc_541804
public loc_54181e
public loc_541838
public loc_541852
public loc_54186c
public loc_541886
public loc_5418a0
public loc_5418ba
public loc_5418d4
public loc_5418ee
public loc_541908
public loc_541922
public loc_54193c
public loc_541956
public loc_541970
public loc_54198a
public loc_5419a4
public loc_5419be
public loc_5419d8
public loc_5419f2
public loc_541a0c
public loc_541a26
public loc_541a40
public loc_541a5a
.text segment byte public use32 'CODE'
_ZN4CPad20EditCodesForControlsEPii:
mov eax, dword ptr [esp + 4]
push esi
mov dword ptr [eax], 0420h
mov edx, 2
xor ecx, ecx
push edi
loc_5414a3:
cmp word ptr [ecx + unk_b731a8], 0
je short loc_5414bc
cmp word ptr [ecx + unk_b72f38], 0
jne short loc_5414bc
lea esi, [edx - 2]
mov dword ptr [eax], esi
loc_5414bc:
cmp word ptr [ecx + unk_b731aa], 0
je short loc_5414d5
cmp word ptr [ecx + unk_b72f3a], 0
jne short loc_5414d5
lea esi, [edx - 1]
mov dword ptr [eax], esi
loc_5414d5:
cmp word ptr [ecx + unk_b731ac], 0
je short loc_5414eb
cmp word ptr [ecx + unk_b72f3c], 0
jne short loc_5414eb
mov dword ptr [eax], edx
loc_5414eb:
cmp word ptr [ecx + unk_b731ae], 0
je short loc_541504
cmp word ptr [ecx + unk_b72f3e], 0
jne short loc_541504
lea esi, [edx + 1]
mov dword ptr [eax], esi
loc_541504:
cmp word ptr [ecx + unk_b731b0], 0
je short loc_54151d
cmp word ptr [ecx + unk_b72f40], 0
jne short loc_54151d
lea esi, [edx + 2]
mov dword ptr [eax], esi
loc_54151d:
add edx, 5
lea esi, [edx - 2]
add ecx, 0Ah
cmp esi, 0FFh
jl near ptr loc_5414a3
mov edx, 03EAh
xor ecx, ecx
mov esi, 2
mov edi, edi
loc_541540:
cmp word ptr [ecx + _ZN4CPad11NewKeyStateE], 0
je short loc_541559
cmp word ptr [ecx + _ZN4CPad11OldKeyStateE], 0
jne short loc_541559
lea edi, [edx - 1]
mov dword ptr [eax], edi
loc_541559:
cmp word ptr [ecx + unk_b73192], 0
je short loc_54156f
cmp word ptr [ecx + unk_b72f22], 0
jne short loc_54156f
mov dword ptr [eax], edx
loc_54156f:
cmp word ptr [ecx + unk_b73194], 0
je short loc_541588
cmp word ptr [ecx + unk_b72f24], 0
jne short loc_541588
lea edi, [edx + 1]
mov dword ptr [eax], edi
loc_541588:
cmp word ptr [ecx + unk_b73196], 0
je short loc_5415a1
cmp word ptr [ecx + unk_b72f26], 0
jne short loc_5415a1
lea edi, [edx + 2]
mov dword ptr [eax], edi
loc_5415a1:
cmp word ptr [ecx + unk_b73198], 0
je short loc_5415ba
cmp word ptr [ecx + unk_b72f28], 0
jne short loc_5415ba
lea edi, [edx + 3]
mov dword ptr [eax], edi
loc_5415ba:
cmp word ptr [ecx + unk_b7319a], 0
je short loc_5415d3
cmp word ptr [ecx + unk_b72f2a], 0
jne short loc_5415d3
lea edi, [edx + 4]
mov dword ptr [eax], edi
loc_5415d3:
add edx, 6
add ecx, 0Ch
dec esi
jne near ptr loc_541540
cmp word ptr ds:[unk_b733a8], 0
pop edi
pop esi
je short loc_5415fc
cmp word ptr ds:[unk_b73138], 0
jne short loc_5415fc
mov dword ptr [eax], 03E8h
loc_5415fc:
cmp word ptr ds:[unk_b733aa], 0
je short loc_541616
cmp word ptr ds:[unk_b7313a], 0
jne short loc_541616
mov dword ptr [eax], 03F5h
loc_541616:
cmp word ptr ds:[unk_b733ac], 0
je short loc_541630
cmp word ptr ds:[unk_b7313c], 0
jne short loc_541630
mov dword ptr [eax], 03F6h
loc_541630:
cmp word ptr ds:[unk_b733ae], 0
je short loc_54164a
cmp word ptr ds:[unk_b7313e], 0
jne short loc_54164a
mov dword ptr [eax], 03F7h
loc_54164a:
cmp word ptr ds:[unk_b733b0], 0
je short loc_541664
cmp word ptr ds:[unk_b73140], 0
jne short loc_541664
mov dword ptr [eax], 03F8h
loc_541664:
cmp word ptr ds:[unk_b733b2], 0
je short loc_54167e
cmp word ptr ds:[unk_b73142], 0
jne short loc_54167e
mov dword ptr [eax], 03F9h
loc_54167e:
cmp word ptr ds:[unk_b733b4], 0
je short loc_541698
cmp word ptr ds:[unk_b73144], 0
jne short loc_541698
mov dword ptr [eax], 03FAh
loc_541698:
cmp word ptr ds:[unk_b733b6], 0
je short loc_5416b2
cmp word ptr ds:[unk_b73146], 0
jne short loc_5416b2
mov dword ptr [eax], 03FBh
loc_5416b2:
cmp word ptr ds:[unk_b733b8], 0
je short loc_5416cc
cmp word ptr ds:[unk_b73148], 0
jne short loc_5416cc
mov dword ptr [eax], 03FCh
loc_5416cc:
cmp word ptr ds:[unk_b733ba], 0
je short loc_5416e6
cmp word ptr ds:[unk_b7314a], 0
jne short loc_5416e6
mov dword ptr [eax], 03FDh
loc_5416e6:
cmp word ptr ds:[unk_b733bc], 0
je short loc_541700
cmp word ptr ds:[unk_b7314c], 0
jne short loc_541700
mov dword ptr [eax], 03FEh
loc_541700:
cmp word ptr ds:[unk_b733be], 0
je short loc_54171a
cmp word ptr ds:[unk_b7314e], 0
jne short loc_54171a
mov dword ptr [eax], 0410h
loc_54171a:
cmp word ptr ds:[unk_b733c0], 0
je short loc_541734
cmp word ptr ds:[unk_b73150], 0
jne short loc_541734
mov dword ptr [eax], 0411h
loc_541734:
cmp word ptr ds:[unk_b733c2], 0
je short loc_54174e
cmp word ptr ds:[unk_b73152], 0
jne short loc_54174e
mov dword ptr [eax], 0409h
loc_54174e:
cmp word ptr ds:[unk_b733c4], 0
je short loc_541768
cmp word ptr ds:[unk_b73154], 0
jne short loc_541768
mov dword ptr [eax], 03FFh
loc_541768:
cmp word ptr ds:[unk_b733c6], 0
je short loc_541782
cmp word ptr ds:[unk_b73156], 0
jne short loc_541782
mov dword ptr [eax], 0400h
loc_541782:
cmp word ptr ds:[unk_b733c8], 0
je short loc_54179c
cmp word ptr ds:[unk_b73158], 0
jne short loc_54179c
mov dword ptr [eax], 0402h
loc_54179c:
cmp word ptr ds:[unk_b733ca], 0
je short loc_5417b6
cmp word ptr ds:[unk_b7315a], 0
jne short loc_5417b6
mov dword ptr [eax], 0401h
loc_5417b6:
cmp word ptr ds:[unk_b733cc], 0
je short loc_5417d0
cmp word ptr ds:[unk_b7315c], 0
jne short loc_5417d0
mov dword ptr [eax], 040Fh
loc_5417d0:
cmp word ptr ds:[unk_b733ce], 0
je short loc_5417ea
cmp word ptr ds:[unk_b7315e], 0
jne short loc_5417ea
mov dword ptr [eax], 0403h
loc_5417ea:
cmp word ptr ds:[unk_b733d0], 0
je short loc_541804
cmp word ptr ds:[unk_b73160], 0
jne short loc_541804
mov dword ptr [eax], 0404h
loc_541804:
cmp word ptr ds:[unk_b733d2], 0
je short loc_54181e
cmp word ptr ds:[unk_b73162], 0
jne short loc_54181e
mov dword ptr [eax], 0405h
loc_54181e:
cmp word ptr ds:[unk_b733d4], 0
je short loc_541838
cmp word ptr ds:[unk_b73164], 0
jne short loc_541838
mov dword ptr [eax], 0406h
loc_541838:
cmp word ptr ds:[unk_b733d6], 0
je short loc_541852
cmp word ptr ds:[unk_b73166], 0
jne short loc_541852
mov dword ptr [eax], 0407h
loc_541852:
cmp word ptr ds:[unk_b733d8], 0
je short loc_54186c
cmp word ptr ds:[unk_b73168], 0
jne short loc_54186c
mov dword ptr [eax], 0408h
loc_54186c:
cmp word ptr ds:[unk_b733da], 0
je short loc_541886
cmp word ptr ds:[unk_b7316a], 0
jne short loc_541886
mov dword ptr [eax], 040Ah
loc_541886:
cmp word ptr ds:[unk_b733dc], 0
je short loc_5418a0
cmp word ptr ds:[unk_b7316c], 0
jne short loc_5418a0
mov dword ptr [eax], 040Bh
loc_5418a0:
cmp word ptr ds:[unk_b733de], 0
je short loc_5418ba
cmp word ptr ds:[unk_b7316e], 0
jne short loc_5418ba
mov dword ptr [eax], 040Ch
loc_5418ba:
cmp word ptr ds:[unk_b733e0], 0
je short loc_5418d4
cmp word ptr ds:[unk_b73170], 0
jne short loc_5418d4
mov dword ptr [eax], 040Dh
loc_5418d4:
cmp word ptr ds:[unk_b733e2], 0
je short loc_5418ee
cmp word ptr ds:[unk_b73172], 0
jne short loc_5418ee
mov dword ptr [eax], 040Eh
loc_5418ee:
cmp word ptr ds:[unk_b733e4], 0
je short loc_541908
cmp word ptr ds:[unk_b73174], 0
jne short loc_541908
mov dword ptr [eax], 0412h
loc_541908:
cmp word ptr ds:[unk_b733e6], 0
je short loc_541922
cmp word ptr ds:[unk_b73176], 0
jne short loc_541922
mov dword ptr [eax], 0413h
loc_541922:
cmp word ptr ds:[unk_b733e8], 0
je short loc_54193c
cmp word ptr ds:[unk_b73178], 0
jne short loc_54193c
mov dword ptr [eax], 0414h
loc_54193c:
cmp word ptr ds:[unk_b733ea], 0
je short loc_541956
cmp word ptr ds:[unk_b7317a], 0
jne short loc_541956
mov dword ptr [eax], 0415h
loc_541956:
cmp word ptr ds:[unk_b733ec], 0
je short loc_541970
cmp word ptr ds:[unk_b7317c], 0
jne short loc_541970
mov dword ptr [eax], 0416h
loc_541970:
cmp word ptr ds:[unk_b733f0], 0
je short loc_54198a
cmp word ptr ds:[unk_b73180], 0
jne short loc_54198a
mov dword ptr [eax], 0418h
loc_54198a:
cmp word ptr ds:[unk_b733ee], 0
je short loc_5419a4
cmp word ptr ds:[unk_b7317e], 0
jne short loc_5419a4
mov dword ptr [eax], 0417h
loc_5419a4:
cmp word ptr ds:[unk_b733f2], 0
je short loc_5419be
cmp word ptr ds:[unk_b73182], 0
jne short loc_5419be
mov dword ptr [eax], 0419h
loc_5419be:
cmp word ptr ds:[unk_b733f4], 0
je short loc_5419d8
cmp word ptr ds:[unk_b73184], 0
jne short loc_5419d8
mov dword ptr [eax], 041Ah
loc_5419d8:
cmp word ptr ds:[unk_b733f6], 0
je short loc_5419f2
cmp word ptr ds:[unk_b73186], 0
jne short loc_5419f2
mov dword ptr [eax], 041Bh
loc_5419f2:
cmp word ptr ds:[unk_b733f8], 0
je short loc_541a0c
cmp word ptr ds:[unk_b73188], 0
jne short loc_541a0c
mov dword ptr [eax], 041Ch
loc_541a0c:
cmp word ptr ds:[unk_b733fa], 0
je short loc_541a26
cmp word ptr ds:[unk_b7318a], 0
jne short loc_541a26
mov dword ptr [eax], 041Dh
loc_541a26:
cmp word ptr ds:[unk_b733fc], 0
je short loc_541a40
cmp word ptr ds:[unk_b7318c], 0
jne short loc_541a40
mov dword ptr [eax], 041Eh
loc_541a40:
cmp word ptr ds:[unk_b733fe], 0
je short loc_541a5a
cmp word ptr ds:[unk_b7318e], 0
jne short loc_541a5a
mov dword ptr [eax], 041Fh
loc_541a5a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
