        lv5: R.Tensor((1, 64, 56, 56), dtype="float32") = R.zeros_like(lv4, dtype="void")
        lv6: R.Tuple(R.Tensor((1, 64, 56, 56), dtype="float32"), R.Tensor((1, 64, 56, 56), dtype="float32")) = lv4, lv5
        lv7: R.Tensor((1, 64, 56, 56), dtype="float32") = lv6[0]
        lv8: R.Tensor((1, 64, 56, 56), dtype="float32") = R.nn.conv2d(lv7, p_layer1_0_conv1_weight, strides=[1, 1], padding=[1, 1, 1, 1], dilation=[1, 1], groups=1, data_layout="NCHW", kernel_layout="OIHW", out_layout="NCHW", out_dtype="float32")
        lv9: R.Tuple(R.Tensor((1, 64, 56, 56), dtype="float32"), R.Tensor((64,), dtype="float32"), R.Tensor((64,), dtype="float32")) = R.nn.batch_norm(lv8, p_layer1_0_bn1_weight, p_layer1_0_bn1_bias, metadata["relax.expr.Constant"][2], metadata["relax.expr.Constant"][3], axis=1, epsilon=1.0000000000000001e-05, center=True, scale=True, momentum=0.10000000000000001, training=False)
        lv10: R.Tensor((1, 64, 56, 56), dtype="float32") = lv9[0]
        lv11: R.Tensor((1, 64, 56, 56), dtype="float32") = R.nn.relu(lv10)
        lv12: R.Tensor((1, 64, 56, 56), dtype="float32") = R.nn.conv2d(lv11, p_layer1_0_conv2_weight, strides=[1, 1], padding=[1, 1, 1, 1], dilation=[1, 1], groups=1, data_layout="NCHW", kernel_layout="OIHW", out_layout="NCHW", out_dtype="float32")
        lv13: R.Tuple(R.Tensor((1, 64, 56, 56), dtype="float32"), R.Tensor((64,), dtype="float32"), R.Tensor((64,), dtype="float32")) = R.nn.batch_norm(lv12, p_layer1_0_bn2_weight, p_layer1_0_bn2_bias, metadata["relax.expr.Constant"][4], metadata["relax.expr.Constant"][5], axis=1, epsilon=1.0000000000000001e-05, center=True, scale=True, momentum=0.10000000000000001, training=False)
        lv14: R.Tensor((1, 64, 56, 56), dtype="float32") = lv13[0]
        lv15: R.Tensor((1, 64, 56, 56), dtype="float32") = R.add(lv14, lv7)
        lv16: R.Tensor((1, 64, 56, 56), dtype="float32") = R.nn.relu(lv15)